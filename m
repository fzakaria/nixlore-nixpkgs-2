From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: 2.14 -> 2.15.1
Date: Wed, 15 Dec 2021 12:01:40 +0000
Message-ID: <149948.rc769561520@nixpkgs.nixlore.dev>
In-Reply-To: <149948.rc766654090@nixpkgs.nixlore.dev>
References: <149948@nixpkgs.nixlore.dev> <149948.rc766654090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149948#discussion_r769561520
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/samples.nix b/pkgs/os-specific/linux/sgx-sdk/samples.nix
> @@ -12,7 +12,7 @@ let
>      buildInputs = [
>        sgx-sdk
>      ];
> -    enableParallelBuilding = true;

Please switch to `false` instead and maybe add a comment. There are efforts to build all packages eventually in parallel.
