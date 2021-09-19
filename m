From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtool: 4a3719b4 -> 2a13539d
Date: Sun, 19 Sep 2021 06:45:14 +0000
Message-ID: <138453.rc711693957@nixpkgs.nixlore.dev>
In-Reply-To: <138453.patch.0273a15785b4@nixpkgs.nixlore.dev>
References: <138453@nixpkgs.nixlore.dev> <138453.patch.0273a15785b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138453#discussion_r711693957
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sigtool/default.nix b/pkgs/os-specific/darwin/sigtool/default.nix
> @@ -6,19 +6,12 @@ stdenv.mkDerivation {
> [...]
>      repo = "sigtool";
> -    rev = "4a3719b42dc91c3f513df94048851cc98e7c7fcf";
> -    sha256 = "04ra1cx7k1sdbkj5yrvl0s3l333vpir8rnm8k1dh2zy1w0a6hpqa";
> +    rev = "2a13539dc4893f39412a3fb810afc78b183df3df";
> +    sha256 = "sha256-iCsdklN3crFx6CKsMIUP/fA3twLh4ArQh7OsVug5UjE=";
>    };
>  
>    nativeBuildInputs = [ pkg-config makeWrapper ];

`makeWrapper` is no longer required, don't forget to remove it from the imports too. Also on the topic of imports, `cmake` isn't used and should also be removed.
