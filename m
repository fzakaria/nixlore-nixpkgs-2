From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Wed, 02 Dec 2020 18:47:57 +0000
Message-ID: <105680.c737424347@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-737424347
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note however that adding the hook to `gnutar` will make it work like this as well when using `nix-shell -p`. Now, I don't think that is a problem because `nix-shell` is meant to be reproducing a build environment, but given so many people (ab)use `nix-shell` with the idea they can just get the tools they want, and ignore they're in a build environment, it could be problematic.

You may call it "abuse", but this is definitely an extremely common usage of `nix-shell` and is [prominently featured in the documentation](https://nixos.org/guides/ad-hoc-developer-environments.html).  And we don't have a good replacement either.
