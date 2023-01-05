From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [22.11] root: 6.26.8 -> 6.26.10 , fix build on aarch64-linux, and add XRootD support
Date: Thu, 05 Jan 2023 13:53:10 +0000
Message-ID: <209158.c1372241680@nixpkgs.nixlore.dev>
In-Reply-To: <209158@nixpkgs.nixlore.dev>
References: <209158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209158#issuecomment-1372241680
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm curious: is there is a specific reason to want 6.26.10 over 6.26.8?

Not really. Just think that it's a "patch release" in semantic versioning perspective. It can be dropped if not that appropriate to backport.

The aarch64-linux fix is the most crucial one, and the XRootD support would also be great to have. I did the XRootD change first before the version bump in #205394 to make the former backportable without the latter version bump.
