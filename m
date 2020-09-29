From: "AluisioASG" <AluisioASG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: 3.2.2 -> 3.7.1
Date: Tue, 29 Sep 2020 14:40:54 +0000
Message-ID: <99004.rc496774318@nixpkgs.nixlore.dev>
In-Reply-To: <99004.rc495974588@nixpkgs.nixlore.dev>
References: <99004@nixpkgs.nixlore.dev> <99004.rc495974588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99004#discussion_r496774318
X-GitHub-Login: AluisioASG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/bin.nix b/pkgs/data/fonts/iosevka/bin.nix
> @@ -1,7 +1,7 @@
>  { stdenv, fetchzip }:
>  
>  let
> -  version = "3.4.6";
> +  version = "3.6.2";

They don't need to be, it just happens that `iosevka-bin` gets updated automatically, while `iosevka` needs the `package.json` to be regenerated. It'd make it less confusing if they were updated in lockstep though.

I think I'll borrow the [nerdfonts update script](https://github.com/NixOS/nixpkgs/blob/a7f375d3354af159eab45896e012fb9e856b93cb/pkgs/data/fonts/nerdfonts/update.sh) to help with that.
