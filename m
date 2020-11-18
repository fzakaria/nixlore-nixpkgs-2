From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: 0.105 -> 0.108
Date: Wed, 18 Nov 2020 11:55:19 +0000
Message-ID: <98423.rc526029717@nixpkgs.nixlore.dev>
In-Reply-To: <98423.patch.1846d6578c58@nixpkgs.nixlore.dev>
References: <98423@nixpkgs.nixlore.dev> <98423.patch.1846d6578c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98423#discussion_r526029717
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -22,13 +22,13 @@ let
> [...]
> +  version = "0.108";
>  
>    src = fetchFromGitHub {
>      owner = "telepresenceio";
>      repo = "telepresence";
>      rev = version;
> -    sha256 = "0fccbd54ryd9rcbhfh5lx8qcc3kx3k9jads918rwnzwllqzjf7sg";
> +    sha256 = "1bidsmxgw4dyx1pb1kxawpza78lw5f3g4l0ym0sqxlvwg6kjqi4f";

I get a hash mismatch here.

Was the release artifact modified in the meantime?

```
hash mismatch in fixed-output derivation '/nix/store/dchkph5d9iiivys61mjpwz9fzhfgj8rg-source':
  wanted: sha256:1bidsmxgw4dyx1pb1kxawpza78lw5f3g4l0ym0sqxlvwg6kjqi4f
  got:    sha256:1f3bamcsdgyjjd9k6ykqx7c2k9bm9qr26c5xh11i7nvy8qrjqpg9
cannot build derivation '/nix/store/q0774w45nggjqfa4jpwn7k767mb2lnmq-python3.8-telepresence-0.108.drv': 1 dependencies couldn't be built
```
