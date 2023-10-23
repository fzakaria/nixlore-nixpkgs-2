From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixosTests.nixos-test-driver: init
Date: Mon, 23 Oct 2023 12:48:07 +0000
Message-ID: <157161.rc1368606981@nixpkgs.nixlore.dev>
In-Reply-To: <157161.rc982199554@nixpkgs.nixlore.dev>
References: <157161@nixpkgs.nixlore.dev> <157161.rc982199554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157161#discussion_r1368606981
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -355,6 +355,7 @@ in
>    nixops = handleTest ./nixops/default.nix {};
>    nixos-generate-config = handleTest ./nixos-generate-config.nix {};
>    nixpkgs = pkgs.callPackage ../modules/misc/nixpkgs/test.nix { inherit evalMinimalConfig; };
> +  nixos-test-driver = handleTest ./nixos-test-driver {};

Will wire it up in driver.
