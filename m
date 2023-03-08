From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/gnupg: init
Date: Wed, 08 Mar 2023 21:05:45 +0000
Message-ID: <214910.c1460875066@nixpkgs.nixlore.dev>
In-Reply-To: <214910@nixpkgs.nixlore.dev>
References: <214910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214910#issuecomment-1460875066
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Tested with `gnupg.tests`

I don't think this is good enough. EDIT: for the change to the test framework. We should build a test suite for the test framework that doesn't involve running all NixOS tests, because that's just not feasible to do for every change to the test framework.
