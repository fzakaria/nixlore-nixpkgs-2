From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.platforms.loongarch64: init
Date: Tue, 25 Apr 2023 01:29:39 +0000
Message-ID: <227560.rc1175926199@nixpkgs.nixlore.dev>
In-Reply-To: <227560.rc1175766763@nixpkgs.nixlore.dev>
References: <227560@nixpkgs.nixlore.dev> <227560.rc1175766763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227560#discussion_r1175926199
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -65,6 +66,7 @@ rec {
>          # "bfd" and "gold" both come from GNU binutils. The existence of Gold
>          # is why we use the more obscure "bfd" and not "binutils" for this
>          # choice.
> +        # Note: The gold is been default using when kernel.execFormat = elf in `development/tools/misc/binutils/default.nix`

Got it.
