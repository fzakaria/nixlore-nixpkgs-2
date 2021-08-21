From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawpile,drawpile-server-headless: 2.1.17 -> 2.1.19
Date: Sat, 21 Aug 2021 09:26:11 +0000
Message-ID: <134331.rc693330676@nixpkgs.nixlore.dev>
In-Reply-To: <134331.rc693273931@nixpkgs.nixlore.dev>
References: <134331@nixpkgs.nixlore.dev> <134331.rc693273931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134331#discussion_r693330676
X-GitHub-Login: fgaz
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

Thanks! By the way, do we have a linter I can use to check for this kind of easily forgettable stuff?
