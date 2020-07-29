From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clipmenu: 6.0.1 -> 6.1.0
Date: Wed, 29 Jul 2020 08:28:44 +0000
Message-ID: <94085.rc462129025@nixpkgs.nixlore.dev>
In-Reply-To: <94085.patch.ce37a2e34913@nixpkgs.nixlore.dev>
References: <94085@nixpkgs.nixlore.dev> <94085.patch.ce37a2e34913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94085#discussion_r462129025
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clipmenu/default.nix b/pkgs/applications/misc/clipmenu/default.nix
> @@ -4,21 +4,22 @@ let
> [...]
>      repo   = "clipmenu";
>      rev    = version;
> -    sha256 = "0053j4i14lz5m2bzc5sch5id5ilr1bl196mp8fp0q8x74w3vavs9";
> +    sha256 = "0ddj5xcwrdb2qvrndvhv8j6swcqc8dvv5i00pqk35rfk5mrl4hwv";
>    };
>  
> -  buildInputs = [ makeWrapper ];
> +  preBuild = ''

```suggestion
  postPatch = ''
```
