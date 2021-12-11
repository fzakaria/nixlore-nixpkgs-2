From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 16:38:18 +0000
Message-ID: <149487.c991705440@nixpkgs.nixlore.dev>
In-Reply-To: <149487@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#issuecomment-991705440
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs some X-libs added, either via `makeWrapper` or `patchelf`. I checked with strace & saw that it was trying to open afew of them right before crashing. I'll fiddle abit more with this package & make a PR against your branch with the fixes when I'm done.

![Bildschirmfoto von 2021-12-11 17-34-07](https://user-images.githubusercontent.com/23431373/145684293-a0068f99-76de-416d-84ff-1a660879768b.png)
