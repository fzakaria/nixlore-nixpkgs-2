From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Sat, 02 Mar 2024 16:52:28 +0000
Message-ID: <188719.c1974849601@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1974849601
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I was surprised that [the frigate package](https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/applications/video/frigate/default.nix?rgh-link-date=2024-02-08T20%3A19%3A11Z#L129) depends on tensorflow instead of tensorflow-lite.

https://github.com/blakeblackshear/frigate/pull/5611

> Have you been able to resolve it?

Won't spend any time on this as long as it is not brought into nixpkgs. It is too hard to reason about the environments of everyone involved otherwise.

I also don't own any coral device fwiw.
