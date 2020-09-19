From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] jdk: point attributes without version suffix to latest
Date: Sat, 19 Sep 2020 15:50:03 +0000
Message-ID: <89731.c695291231@nixpkgs.nixlore.dev>
In-Reply-To: <89731@nixpkgs.nixlore.dev>
References: <89731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89731#issuecomment-695291231
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's about 200 changed packages left, but I'm not going to change all of them to jdk8.  I've changed all the ones that take long to build (chromium) or that are used as dependencies (antlr).  I've also fixed all the newly broken packages.

The remaining failures are already broken on master as far as I can tell.
