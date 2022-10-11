From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 11 Oct 2022 16:02:06 +0000
Message-ID: <194310.rc992520070@nixpkgs.nixlore.dev>
In-Reply-To: <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev> <194310.patch.e28c49d86d43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#discussion_r992520070
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/curl-impersonate.nix b/nixos/tests/curl-impersonate.nix
> @@ -0,0 +1,124 @@
> +import ./make-test-python.nix ({ pkgs, lib, ... }: let

I was also confused about what this test file was actually testing, so it might be worth adding a comment with some of the information in https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1272167835
