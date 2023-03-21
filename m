From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Tue, 21 Mar 2023 14:52:08 +0000
Message-ID: <191207.rc1143515870@nixpkgs.nixlore.dev>
In-Reply-To: <191207.rc1142831979@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev> <191207.rc1142831979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#discussion_r1143515870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/21.nix b/pkgs/development/libraries/protobuf/21.nix
> @@ -0,0 +1,6 @@
> +{ callPackage, abseil-cpp, ... }:
> +
> +callPackage ./generic-v3-cmake.nix {

we can probably remove it. shouldn't be meaningful anymore.
