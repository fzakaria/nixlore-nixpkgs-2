From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgx-sdk, sgx-psw: 2.14 -> 2.15.1
Date: Fri, 10 Dec 2021 14:02:42 +0000
Message-ID: <149948.rc766701757@nixpkgs.nixlore.dev>
In-Reply-To: <149948.rc766654090@nixpkgs.nixlore.dev>
References: <149948@nixpkgs.nixlore.dev> <149948.rc766654090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149948#discussion_r766701757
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

Yes, it failed randomly. Also, it's not too important to have it for the samples: they're tiny and build quickly.
