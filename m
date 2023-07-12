From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g3kb-switch: init at 1.3
Date: Wed, 12 Jul 2023 09:40:06 +0000
Message-ID: <243032.rc1260908397@nixpkgs.nixlore.dev>
In-Reply-To: <243032@nixpkgs.nixlore.dev>
References: <243032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243032#discussion_r1260908397
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/g3kb-switch/default.nix b/pkgs/desktops/gnome/extensions/g3kb-switch/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = "1.2";
> +    sha256 = "sha256-Nq2psfy51hZQEm57PUSvs17Pp2z6pe30h9BOLbOYV4k=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +    glib

It links against glib so this should go to `buildInputs`.
