From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix failing patch downloads.
Date: Wed, 18 Aug 2021 17:57:26 +0000
Message-ID: <134354.c901315454@nixpkgs.nixlore.dev>
In-Reply-To: <134354@nixpkgs.nixlore.dev>
References: <134354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134354#issuecomment-901315454
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat :

Huh, super weird. I just got that:

```
hash mismatch in fixed-output derivation '/nix/store/kxgk9q4wkakv3f601y5g4qrglizmzb94-c4cf527ea227edb468a84bf9b8ce996807bd6992.patch':
  wanted: sha256:0y0b0lb2nq5p9kx13b59b2jaz157mvflliw1qdvg1v1hynvgb8m4
  got:    sha256:1qkr7d46aqj0xmbi97i0pk9k6n0nbilzrg2gvicdn4i3dv15dj7z
```

I wonder if that new URL isn't super stable?
