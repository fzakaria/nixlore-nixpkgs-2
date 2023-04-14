From: "chenlijun99" <chenlijun99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] oci-image: init scripts to build and upload image
Date: Fri, 14 Apr 2023 23:22:57 +0000
Message-ID: <119856.c1509387276@nixpkgs.nixlore.dev>
In-Reply-To: <119856@nixpkgs.nixlore.dev>
References: <119856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119856#issuecomment-1509387276
X-GitHub-Login: chenlijun99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also would love to see this merged.

Hi @puffnfresh. By any chance, are you using Oracle's ARM VPS? If yes, didn't you cross-compile the image for "aarch64-linux" on a "x86_64-linux" machine? I'm asking because I tried to copy the modules of this PR and then to cross-build an image, but I get the error:

```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/8ifcgasp770hf6ffc98kz3wrn23bcspc-nixos-enter.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test}
```

If you did something similar, I would really appreciate some suggestions. Thanks!
