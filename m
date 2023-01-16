From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lzip: drop unused 'texinfo' input
Date: Mon, 16 Jan 2023 15:16:32 +0000
Message-ID: <210727.rc1071354442@nixpkgs.nixlore.dev>
In-Reply-To: <210727.patch.69b181af30d1@nixpkgs.nixlore.dev>
References: <210727@nixpkgs.nixlore.dev> <210727.patch.69b181af30d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210727#discussion_r1071354442
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lzip/default.nix b/pkgs/tools/compression/lzip/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>    version = "1.23";
>    outputs = [ "out" "man" "info" ];
>  
> -  nativeBuildInputs = [ texinfo ];
> +  nativeBuildInputs = [ ];

```suggestion
```
might as well
