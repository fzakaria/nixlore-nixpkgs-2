From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Thu, 07 Oct 2021 16:14:30 +0000
Message-ID: <137197.rc724333769@nixpkgs.nixlore.dev>
In-Reply-To: <137197.rc724331281@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev> <137197.rc724331281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#discussion_r724333769
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix-fetch.nix b/nixos/tests/nix-fetch.nix
> @@ -0,0 +1,133 @@
> +import ./make-test-python.nix ({ lib, pkgs, ... } : rec {
> +  name = "nixos-generate-config";

o:)
