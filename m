From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Platform config improvements
Date: Thu, 18 Feb 2021 22:02:34 +0000
Message-ID: <105294.rc578775840@nixpkgs.nixlore.dev>
In-Reply-To: <105294.patch.04f697320095@nixpkgs.nixlore.dev>
References: <105294@nixpkgs.nixlore.dev> <105294.patch.04f697320095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105294#discussion_r578775840
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -187,6 +187,7 @@ stdenv.mkDerivation {
>        else if targetPlatform.isAlpha then "alpha"
>        else if targetPlatform.isVc4 then "vc4"
>        else if targetPlatform.isOr1k then "or1k"
> +      else if targetPlatform.isRiscV then "lriscv"

Did you test this? I tried to build NixOS on RISC-V a few months ago and I added "riscv" which seemed to work.
I'm now rebasing my branch on top of master and I have a conflict here.
