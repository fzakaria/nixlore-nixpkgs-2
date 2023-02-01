From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] handbrake: 1.5.1 -> 1.6.1
Date: Wed, 01 Feb 2023 22:17:45 +0000
Message-ID: <212306.c1412815316@nixpkgs.nixlore.dev>
In-Reply-To: <212306@nixpkgs.nixlore.dev>
References: <212306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212306#issuecomment-1412815316
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it’ll be 3-4 days before i get a chance to do that, but yeah if nobody beats me to it i’ll look into the svt-av1 stuff 👍

you might also try cross-compiling: you can probably tell a lot here without actually deploying/running it on HW. handbrake with broken-at-runtime AV1 on aarch64 would still be much better than handbrake uncompilable for aarch64.

> On Feb 1, 2023, at 21:57, laalsaas ***@***.***> wrote:
> 
> ﻿
> I agree with Sandro here.
> 
> @uninsane svt-av1 was marked as broken 2 years ago, can you try if a new version fixed the issue on aarch64 and nixpkgs just forgot to set broken to false? I don't have aarch64 hardware, so i can't test.
> 
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you were mentioned.
