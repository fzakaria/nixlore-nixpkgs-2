From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nix: factor out common.nix
Date: Fri, 28 Jan 2022 20:54:16 +0000
Message-ID: <156663.c1024627789@nixpkgs.nixlore.dev>
In-Reply-To: <156663@nixpkgs.nixlore.dev>
References: <156663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156663#issuecomment-1024627789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another idea to make the use-case easier is to call `makeExtensible` on `nixVersions` which would let you write

If that is not written into the documentation like this, no normal or advanced user will be able to come up with this in a reasonable amount of time.

> nix_unstable has become irrelevant anyway, as we're unlikely to need it between the now-frequent releases. 

If certain PRs still take months to merge it is not irrelevant which is certainly the case.

> When we do need it, it seems better to use the flake (or "legacy" import) instead, so we get the exact version we want.

If you are not using flakes you're uselessly duplicating a lot of core libraries and deployment from multiple to multiple machines becomes unnecessarily hard and you're also wasting storage. Switching to flakes on the other hand is a very time consuming and frustrating process and took me the better part of two weeks which I can't really recommend to anyone.
