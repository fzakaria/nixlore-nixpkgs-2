From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: add callFile to make it more convenient to call files
Date: Mon, 13 Feb 2023 17:19:30 +0000
Message-ID: <215751.c1428340789@nixpkgs.nixlore.dev>
In-Reply-To: <215751@nixpkgs.nixlore.dev>
References: <215751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215751#issuecomment-1428340789
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no lib.newScope  there is pkgs.newScope which does the same thing I'm doing in this pr https://github.com/NixOS/nixpkgs/blob/14cb2130bb78b96853e576d21ea823b1b19f39de/pkgs/top-level/splice.nix#L147

> but right now if people forget to update these jq-generated lists (like I did twice) there is no error message and the failure mode is really hard to troubleshoot due to the multiple layers of default arguments.

This isn't a regression, instead this pr is an improvement because previously you had to pass the arguments manually to all the imports

I don't understand what the issue with the priorities is
