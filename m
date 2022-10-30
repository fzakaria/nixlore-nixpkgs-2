From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nedit: use xorg.* packages directly instead of xlibsWrapper indirection
Date: Sun, 30 Oct 2022 12:49:38 +0000
Message-ID: <198611.rc1008848897@nixpkgs.nixlore.dev>
In-Reply-To: <198611.patch.da9574e43153@nixpkgs.nixlore.dev>
References: <198611@nixpkgs.nixlore.dev> <198611.patch.da9574e43153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198611#discussion_r1008848897
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nedit/default.nix b/pkgs/applications/editors/nedit/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  nativeBuildInputs = [ xlibsWrapper ];
> -  buildInputs = [ motif libXpm ];
> +  nativeBuildInputs = [ ];

```suggestion
```
