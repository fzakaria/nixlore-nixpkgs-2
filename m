From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: init at 0.2.0
Date: Sat, 25 Dec 2021 23:11:14 +0000
Message-ID: <152042.rc775177562@nixpkgs.nixlore.dev>
In-Reply-To: <152042.rc775174054@nixpkgs.nixlore.dev>
References: <152042@nixpkgs.nixlore.dev> <152042.rc775174054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152042#discussion_r775177562
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/age-plugin-yubikey/default.nix b/pkgs/tools/security/age-plugin-yubikey/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, pkg-config
> +, pcsclite
> +, PCSC
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "age-plugin-yubikey";
> +  version = "unstable-2021-12-24";

Sure, but just use the commit as a `rev` and change `version` to `0.2.0`. Maybe add a comment that there's no tag for this release.
