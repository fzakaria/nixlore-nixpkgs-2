From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-20.09] Add ghc8102BinaryMinimal to stay within hydra limits on aarch64
Date: Wed, 04 Nov 2020 17:35:02 +0000
Message-ID: <102504.c721872733@nixpkgs.nixlore.dev>
In-Reply-To: <102504@nixpkgs.nixlore.dev>
References: <102504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102504#issuecomment-721872733
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect it will get into `cache.nixos.org` anyway but we'll see.

```
$ nix build /nix/store/5c5bfc6n1ynr2anajix18l6brdv6dqhq-ghc-8.10.2-binary
[... fetched from cache.nixos.org]
```
(this one [was used](https://hydra.nixos.org/build/129665789#tabs-buildsteps) for current nixpkgs master)
