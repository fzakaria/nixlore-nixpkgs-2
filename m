From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of Haskell's `evdev` fails
Date: Thu, 08 Sep 2022 19:25:22 +0000
Message-ID: <189673.c1241133640@nixpkgs.nixlore.dev>
In-Reply-To: <189673@nixpkgs.nixlore.dev>
References: <189673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189673#issuecomment-1241133640
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tannerlegvold Thanks for reporting this!

We'd appreciate if you'd send a PR disabling the tests for `evdev` and marking it unbroken.

Here's an example PR:

https://github.com/NixOS/nixpkgs/pull/173658
