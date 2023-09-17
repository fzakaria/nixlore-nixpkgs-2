From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aws-encryption-sdk Python Package
Date: Sun, 17 Sep 2023 14:10:31 +0000
Message-ID: <178541.rc1328099018@nixpkgs.nixlore.dev>
In-Reply-To: <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev> <178541.patch.02cc880a0ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541#discussion_r1328099018
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-encryption-sdk/default.nix b/pkgs/development/python-modules/aws-encryption-sdk/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "aws-encryption-sdk";
> +  version = "3.1.1";
> +  format = "setuptools";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0qwmgwzhakb8xdby97vafg3rcll0zlvx0kdymhf6p3f6iw0vypwd";

Could you please use SRI hash?
> Nixpkgs contributors are currently recommended to use hash.

https://nixos.org/manual/nixpkgs/stable/#fetchurl
