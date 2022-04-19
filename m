From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] evolution: disable hardware accelerated HTML rendering
Date: Tue, 19 Apr 2022 09:07:37 +0000
Message-ID: <169170.c1102350224@nixpkgs.nixlore.dev>
In-Reply-To: <169170@nixpkgs.nixlore.dev>
References: <169170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169170#issuecomment-1102350224
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we would debug webkitgtk but yeah, this should work. It will not fix other apps affected by this or nixos-unstable but I would expect there to be no side-effects at least.

Yes. So far anything else does not seem to be affected. Epiphany in particular is fine. I don't have a good way to see whether unstable is affected as well. If so, we can rootcause there. If not, :+1:.

For me it's mostly important to unbreak Evolution on 21.11 ASAP.
