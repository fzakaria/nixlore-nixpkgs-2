From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 11 Oct 2022 16:40:47 +0000
Message-ID: <194310.rc992558235@nixpkgs.nixlore.dev>
In-Reply-To: <194310.rc992520070@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.rc992520070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r992558235
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/curl-impersonate.nix b/nixos/tests/curl-impersonate.nix
> @@ -0,0 +1,124 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: let

Good call! I've added some comments at the top and throughout the test now which hopefully should explain enough of what's going on
