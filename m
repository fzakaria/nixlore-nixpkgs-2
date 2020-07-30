From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: enable libpkix build
Date: Thu, 30 Jul 2020 11:30:46 +0000
Message-ID: <94188.c666310792@nixpkgs.nixlore.dev>
In-Reply-To: <94188@nixpkgs.nixlore.dev>
References: <94188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94188#issuecomment-666310792
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OK, I hope it will be fine. And this PR certainly seems to be a significant improvement anyway.
> 
>     * libnsspem seems typically [packaged separately](https://repology.org/project/nss-pem/versions)
> 
>     * the smime tool doesn't seem even packaged for Debian/Ubuntu

Sorry for overlooking this when doing the makefile -> gyp switch.

The PEM story is this whole weird thing where we ship this ancient patch introduced in #112 
Other distros use [this](https://github.com/kdudka/nss-pem). I'm still not entirely clear on how to test any of this, as I'm sure I've stated before.
