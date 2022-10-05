From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Wed, 05 Oct 2022 08:40:41 +0000
Message-ID: <194345.c1268130517@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#issuecomment-1268130517
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The argument is just that this is a useful function

But is it useful to nixpkgs?  Nixpkgs is (a) a collection of expressions for building software and (b) Nix subroutines needed by (a).

If there is some software you want to package within nixpkgs that needs this subroutine, it would be a great idea to include it with the PR which adds that software package.
