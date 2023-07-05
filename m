From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.autobahn: 22.7.1 -> 23.6.2
Date: Wed, 05 Jul 2023 16:42:29 +0000
Message-ID: <241713.rc1253371599@nixpkgs.nixlore.dev>
In-Reply-To: <241713.patch.47be8669da0d@nixpkgs.nixlore.dev>
References: <241713@nixpkgs.nixlore.dev> <241713.patch.47be8669da0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241713#discussion_r1253371599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autobahn/default.nix b/pkgs/development/python-modules/autobahn/default.nix
> @@ -110,7 +102,7 @@ buildPythonPackage rec {
>      serialization = [ cbor2 flatbuffers msgpack ujson py-ubjson ];
>      twisted = [ attrs args.twisted zope_interface ];
>      ui = [ pygobject3 ];
> -    xbr = [ base58 cbor2 click ecdsa eth-abi jinja2 hkdf mnemonic py-ecc py-eth-sig-utils py-multihash rlp spake2 twisted /* web3 xbr */ yapf /* zlmdb */ ];
> +    xbr = [ base58 cbor2 click ecdsa eth-abi jinja2 hkdf mnemonic py-ecc py-multihash rlp spake2 twisted /* web3 py-eth-sig-utils xbr */ yapf /* zlmdb */ ];

```suggestion
    xbr = [ base58 cbor2 click ecdsa eth-abi jinja2 hkdf mnemonic py-ecc /* py-eth-sig-utils */ py-multihash rlp spake2 twisted /* web3 xbr */ yapf /* zlmdb */ ];
```
those are supposed to be sorted
