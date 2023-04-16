From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Sun, 16 Apr 2023 22:31:12 +0000
Message-ID: <226489.rc1168041997@nixpkgs.nixlore.dev>
In-Reply-To: <226489.r1387078299@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.r1387078299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1168041997
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/README.md b/pkgs/development/mobile/androidenv/README.md
> @@ -10,6 +10,7 @@ You may need to make yourself familiar with [tests](https://nixos.org/manual/nix
>  
>  ```shell
>  $ export NIXPKGS_ALLOW_UNFREE=1
> +$ export NIXPKGS_ACCEPT_ANDROID_SDK_LICENSE=1

Could you please move this to a separate PR?  It is not really related to the `libgcc_s` issue and I'm not the right reviewer for it.
