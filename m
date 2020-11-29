From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blis: 0.7.2 -> 0.7.3
Date: Sun, 29 Nov 2020 07:49:16 +0000
Message-ID: <105327.c735357034@nixpkgs.nixlore.dev>
In-Reply-To: <105327@nixpkgs.nixlore.dev>
References: <105327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105327#issuecomment-735357034
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > aarch failure i in dependent package
> 
> It currently does not make sense to build BLIS on anything else than x86_64. I'll update platforms.

Restricted `platforms` in the second commit.
