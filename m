From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix: put each version in a separate file
Date: Sun, 22 Jan 2023 05:21:54 +0000
Message-ID: <211172.rc1083392923@nixpkgs.nixlore.dev>
In-Reply-To: <211172.rc1083375552@nixpkgs.nixlore.dev>
References: <211172@nixpkgs.nixlore.dev> <211172.rc1083375552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211172#discussion_r1083392923
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -46,67 +46,29 @@ let
> [...]
> -    sha256 = "sha256-sQ9C101CL/eVN5JgH91ozHFWU4+bXr8/Fi/8NQk6xRI=";
> -    patches = [
> -      ./patches/flaky-tests.patch
> -      patch-sqlite-exception
> -    ];
> -  };
> -
> -  stable = self.nix_2_12;

Unfortunately that would not accomplish the goal of this PR, which is to avoid merge conflicts.
