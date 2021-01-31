From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 31 Jan 2021 18:05:54 +0000
Message-ID: <100655.c770423569@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-770423569
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my current attempt, you'll notice it doesn't even try to use a full blown FHS env, since using a ld.so.cache is making that redundant.

The problem is I'm not sure how to get it to pick up the DRI stack. Do I need to put all the DRI libs in the cache too?

[nix-steamrt.tar.gz](https://github.com/NixOS/nixpkgs/files/5900360/nix-steamrt.tar.gz)
