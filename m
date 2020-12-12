From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ATS2: add support for Darwin platform with a GCC toolchain
Date: Sat, 12 Dec 2020 22:15:47 +0000
Message-ID: <89283.c743912801@nixpkgs.nixlore.dev>
In-Reply-To: <89283@nixpkgs.nixlore.dev>
References: <89283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89283#issuecomment-743912801
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like upstream has some suggestion about how to build with Clang? Let's see if that works, it would be nice to use the platform-native `stdenv` where it can be supported.

@avanov I don't really use ATS lately, but as far as I'm concerned, you can add yourself to the `maintainers` if you would like.
