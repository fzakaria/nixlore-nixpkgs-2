From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile,drawpile-server-headless: 2.1.17 -> 2.1.19
Date: Sat, 21 Aug 2021 00:21:48 +0000
Message-ID: <134331.rc693273931@nixpkgs.nixlore.dev>
In-Reply-To: <134331.patch.525400405ee9@nixpkgs.nixlore.dev>
References: <134331@nixpkgs.nixlore.dev> <134331.patch.525400405ee9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134331#discussion_r693273931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
> @@ -69,23 +69,15 @@ let
> [...]
>      rev = version;
> -    sha256 = "sha256-AFFY+FcY9ExAur13OoWR9285RZtBe6jnRIrwi5raiCM=";
> +    sha256 = "sha256-MNmzcqTHfMms6q3ZilrChE5WoGzGxnAOkB0a75udA1I=";
>    };
>  
> -  patches = [
> -    # fix for libmicrohttpd 0.9.71
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
