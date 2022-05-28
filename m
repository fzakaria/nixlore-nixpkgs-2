From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bctoolbox: 5.1.17 -> 5.1.32
Date: Sat, 28 May 2022 07:54:10 +0000
Message-ID: <174380.c1140200376@nixpkgs.nixlore.dev>
In-Reply-To: <174380@nixpkgs.nixlore.dev>
References: <174380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174380#issuecomment-1140200376
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c They should. Otherwise we might end up with broken functionality in linphone desktop (even if it builds). The chances aren't that high, but short of testing by hand, we'd have no way to assert everything still works fine.

Although for this particular bump, I've reviewed the changes and I think it's very unlikely that it would break anything.

Edit: BC does not maintain a compatibility matrix between the different libraries. The submodules of the [Linphone SDK](https://gitlab.linphone.org/BC/public/linphone-sdk) are considered to be the single source of truth in that regard.
