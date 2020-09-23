From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: support setting test-threads
Date: Wed, 23 Sep 2020 15:51:36 +0000
Message-ID: <97603.rc493703571@nixpkgs.nixlore.dev>
In-Reply-To: <97603.patch.e4c71e6c6c76@nixpkgs.nixlore.dev>
References: <97603@nixpkgs.nixlore.dev> <97603.patch.e4c71e6c6c76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97603#discussion_r493703571
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -29,6 +29,7 @@
>  , target ? null
>  , cargoVendorDir ? null
>  , checkType ? buildType
> +, cargoParallelTestThreads ? true

Can you add this flags to the manual?
