From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: 2.14 -> 2.15.1
Date: Wed, 15 Dec 2021 12:12:20 +0000
Message-ID: <149948.rc769568917@nixpkgs.nixlore.dev>
In-Reply-To: <149948.rc766654090@nixpkgs.nixlore.dev>
References: <149948@nixpkgs.nixlore.dev> <149948.rc766654090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149948#discussion_r769568917
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/samples.nix b/pkgs/os-specific/linux/sgx-sdk/samples.nix
> @@ -12,7 +12,7 @@ let
>      buildInputs = [
>        sgx-sdk
>      ];
> -    enableParallelBuilding = true;

That makes sense, thanks. Force-pushed [a new version](https://github.com/NixOS/nixpkgs/compare/124ad4ba0539f59ebaef0f1095912e8d928eb65a..4f7f8d0b2dce31038d1fde0d5d8321e68f16e0c6).
