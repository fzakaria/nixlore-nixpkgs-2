From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mongoc: 1.23.1 -> 1.23.2
Date: Fri, 17 Feb 2023 10:59:28 +0000
Message-ID: <216226.rc1109631002@nixpkgs.nixlore.dev>
In-Reply-To: <216226.patch.3dbc3b9c6502@nixpkgs.nixlore.dev>
References: <216226@nixpkgs.nixlore.dev> <216226.patch.3dbc3b9c6502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216226#discussion_r1109631002
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mongoc/default.nix b/pkgs/development/libraries/mongoc/default.nix
> @@ -10,21 +10,31 @@
> [...]
>      url = "https://github.com/mongodb/mongo-c-driver/releases/download/${version}/mongo-c-driver-${version}.tar.gz";
> -    sha256 = "1vnnk3pwbcmwva1010bl111kdcdx3yb2w7j7a78hhvrm1k9r1wp8";
> +    sha256 = "08v7xc5m86apd338swd8g83ccvd6ni75xbdhqqwkrjbznljf8fjf";
>    };
>  
>    # https://github.com/NixOS/nixpkgs/issues/25585
>    preFixup = ''rm -rf "$(pwd)" '';
> +  postPatch = ''

Please add a comment/link to/about the upstream issue.
