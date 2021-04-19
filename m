From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cryptography: Update Cargo hash
Date: Mon, 19 Apr 2021 14:58:04 +0000
Message-ID: <119640.rc615924035@nixpkgs.nixlore.dev>
In-Reply-To: <119640.rc615214401@nixpkgs.nixlore.dev>
References: <119640@nixpkgs.nixlore.dev> <119640.rc615214401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119640#discussion_r615924035
X-GitHub-Login: centromere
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

I disabled the binary cache and was building all dependencies of an application from source.
