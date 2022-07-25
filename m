From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apple-m1 compiler optimisations for aarch64-darwin?
Date: Mon, 25 Jul 2022 10:58:42 +0000
Message-ID: <166401.c1193898846@nixpkgs.nixlore.dev>
In-Reply-To: <166401@nixpkgs.nixlore.dev>
References: <166401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166401#issuecomment-1193898846
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash, you want to update stdenv LLVM without bumping the version in the bootstrap-tools?

I have seen nixpkgs use llvm v4 in bootstrap tools and llvm v7 in the stdenv. It should be possible to bootstrap llvm like this. I'm not advocating for it though, and in general I don't mind updating bootstrap tools more frequently if it makes things easier.
