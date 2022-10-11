From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.bip_utils: 2.2.1 -> 2.7.0
Date: Tue, 11 Oct 2022 10:41:03 +0000
Message-ID: <194954.rc992153546@nixpkgs.nixlore.dev>
In-Reply-To: <194954.rc990659654@nixpkgs.nixlore.dev>
References: <194954@nixpkgs.nixlore.dev> <194954.rc990659654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194954#discussion_r992153546
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ed25519-blake2b/default.nix b/pkgs/development/python-modules/ed25519-blake2b/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  pname = "ed25519-blake2b";
> +  version = "1.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-0aHLkDLsMHzpW0HGGUQP1NP87MGPIkA1zH1tx6fY70A=";
> +  };
> +

> Also please rm **pycache** in postPatch like the diff in https://github.com/Matoking/python-ed25519-blake2b/blob/master/test_ed25519_kat.py

These cached objects are not included in the PyPi distribution used here afaik.
