From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Mon, 17 Apr 2023 12:25:47 +0000
Message-ID: <226489.rc1168605529@nixpkgs.nixlore.dev>
In-Reply-To: <226489.rc1168041997@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.rc1168041997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168605529
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
> @@ -10,6 +10,7 @@ You may need to make yourself familiar with [tests](https://nixos.org/manual/nix
>  
>  ```shell
>  $ export NIXPKGS_ALLOW_UNFREE=1
> +$ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1

Those changes was in the spirit of Boy Scout Rule:

> The Boy Scouts have a rule: “Always leave the campground cleaner than you found it”

but anyway! I revert them back as you requested. check https://github.com/NixOS/nixpkgs/pull/226489/commits/398f142623dee16188587d66c83375c5fddb739c
