From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Thu, 17 Jun 2021 00:27:25 +0000
Message-ID: <126688.c862821748@nixpkgs.nixlore.dev>
In-Reply-To: <126688@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#issuecomment-862821748
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changes: https://gitlab.freedesktop.org/polkit/polkit/-/commit/2e5348bf4eb0ef984db32f7f96ec6722d441c6ca
> 
> Meson is now supported so we might want to switch to that. (Will need a patch in lieu of `installFlags`.)
> 
> Should likely target staging branch since it causes a mass rebuild.

I think the current efforts are still valuable, and it looks like @Binary-Eater gave it a fair try.

Meson support can be added later.
