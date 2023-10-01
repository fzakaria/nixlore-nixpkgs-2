From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_19: remove
Date: Sun, 01 Oct 2023 01:28:08 +0000
Message-ID: <258306.rc1342038855@nixpkgs.nixlore.dev>
In-Reply-To: <258306.patch.2814ef246f3a@nixpkgs.nixlore.dev>
References: <258306@nixpkgs.nixlore.dev> <258306.patch.2814ef246f3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258306#discussion_r1342038855
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24754,9 +24754,6 @@ with pkgs;
>    protobuf3_20 = callPackage ../development/libraries/protobuf/3.20.nix {
>      abseil-cpp = abseil-cpp_202103;
>    };
> -  protobuf3_19 = callPackage ../development/libraries/protobuf/3.19.nix {

Probably add an alias?
