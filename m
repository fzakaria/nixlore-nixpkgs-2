From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2020.12.1 -> 2020.12.2
Date: Wed, 30 Dec 2020 15:52:01 +0000
Message-ID: <107975.rc550240114@nixpkgs.nixlore.dev>
In-Reply-To: <107975.patch.c8be6394ecf5@nixpkgs.nixlore.dev>
References: <107975@nixpkgs.nixlore.dev> <107975.patch.c8be6394ecf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107975#discussion_r550240114
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/HAP-python/default.nix b/pkgs/development/python-modules/HAP-python/default.nix
> @@ -1,16 +1,16 @@
>  { lib, buildPythonPackage, fetchFromGitHub, isPy3k, curve25519-donna, ed25519
> -, cryptography, ecdsa, zeroconf, pytest }:
> +, cryptography, ecdsa, zeroconf, pytestCheckHook }:

TIL, very nice :+1: .
