From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Sun, 05 Mar 2023 16:23:15 +0000
Message-ID: <187303.rc1125694763@nixpkgs.nixlore.dev>
In-Reply-To: <187303.rc1125683617@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.rc1125683617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1125694763
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    gtk3
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [

I just build it just fine directly from master. Also, `python3.pkgs` is fine.
