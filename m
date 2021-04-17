From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: Update Cargo hash
Date: Sat, 17 Apr 2021 06:17:27 +0000
Message-ID: <119640.rc615214401@nixpkgs.nixlore.dev>
In-Reply-To: <119640.patch.a6439090f073@nixpkgs.nixlore.dev>
References: <119640@nixpkgs.nixlore.dev> <119640.patch.a6439090f073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119640#discussion_r615214401
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
> @@ -33,7 +33,7 @@ buildPythonPackage rec {
>      inherit src;
>      sourceRoot = "${pname}-${version}/${cargoRoot}";
>      name = "${pname}-${version}";
> -    sha256 = "1wisxmq26b8ml144m2458sgcbk8jpv419j01qmffsrfy50x9i1yw";
> +    sha256 = "1m6smky4nahwlp4hn6yzibrcxlbsw4nx162dsq48vlw8h1lgjl62";

This should not happen on a Rust update. We should figure out the source of this change, rather than just updating hashes without understanding. I will have a look.
