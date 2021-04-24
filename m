From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: add instructions for creating package tests
Date: Sat, 24 Apr 2021 17:10:16 +0000
Message-ID: <120534.c826123417@nixpkgs.nixlore.dev>
In-Reply-To: <120534@nixpkgs.nixlore.dev>
References: <120534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120534#issuecomment-826123417
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto thanks!

>There are also tests in pkgs/tests

oh, i see that for the first time (it exists since 2004 :open_mouth: )

>should these be moved on to their respective software directory ?

if possible, yes.

i would like to have a general `test-version.nix`, that would fit there well

or if a test includes multiple packages, like many nixosTests
