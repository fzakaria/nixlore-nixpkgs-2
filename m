From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Updates
Date: Sun, 03 Jan 2021 02:25:32 +0000
Message-ID: <108261.rc550945744@nixpkgs.nixlore.dev>
In-Reply-To: <108261.rc550943094@nixpkgs.nixlore.dev>
References: <108261@nixpkgs.nixlore.dev> <108261.rc550943094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108261#discussion_r550945744
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/slang/default.nix b/pkgs/development/libraries/slang/default.nix
> @@ -1,10 +1,19 @@
> [...]
> +  pname = "slang";
> +  version = "2.3.2";
> +
>    src = fetchurl {
> -    url = "https://www.jedsoft.org/releases/slang/${name}.tar.bz2";
> -    sha256 = "06p379fqn6w38rdpqi98irxi2bf4llb0rja3dlgkqz7nqh7kp7pw";
> +    url = "https://www.jedsoft.org/releases/slang/${pname}-${version}.tar.bz2";
> +    sha256 = "sha256-/J47D8T2fDwfbUPJDBalxC0Re44oRXxbRoMbi1064xo=";

It is not so messy, I think. It is just a batch update, following a logical flow from dependencies to apps.
