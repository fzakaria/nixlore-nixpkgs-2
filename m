From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: don't use libxcrypt on FreeBSD
Date: Wed, 18 Jan 2023 14:59:10 +0000
Message-ID: <211406.c1387209543@nixpkgs.nixlore.dev>
In-Reply-To: <211406@nixpkgs.nixlore.dev>
References: <211406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211406#issuecomment-1387209543
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Is there a reason we don't just do `enableCrypt ? !stdenv.isFreeBSD`?~~

Ah I am guessing

> Without libxcrypt, Perl will still find FreeBSD's crypt functions.

That is why.
