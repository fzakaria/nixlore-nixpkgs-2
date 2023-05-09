From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] health: init at 0.94.0
Date: Tue, 09 May 2023 19:12:07 +0000
Message-ID: <230896.rc1189033801@nixpkgs.nixlore.dev>
In-Reply-To: <230896.rc1189025438@nixpkgs.nixlore.dev>
References: <230896@nixpkgs.nixlore.dev> <230896.rc1189025438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230896#discussion_r1189033801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/health/default.nix b/pkgs/applications/misc/health/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    patches = [ ./update_gtk4_cargo_deps.patch ];
> +    name = "${pname}-${version}";
> +    hash = "sha256-j0I0vKoGaf2pce2C/xkz+nJYCfLvHB5F6Q9XpJtABMI=";
> +  };
> +
> +  patches = [
> +    ./max_size_tightending_thresh.patch
> +    ./password_entry_max_value.patch

The first is included in https://gitlab.gnome.org/World/Health/-/commit/9d5036d87732779eebe0674721f07265516d0ecc
The second is in https://gitlab.gnome.org/World/Health/-/commit/864d961a3c4ef30dfe290029b8abf68ee16ded19
The cargo update is mentioned in this issue https://gitlab.gnome.org/World/Health/-/issues/174
We just have to wait for the next release.
