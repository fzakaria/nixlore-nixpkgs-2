From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 13 May 2021 23:57:44 +0000
Message-ID: <105026.c840901231@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-840901231
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm running into problems cross compiling the bootstrap tools with the new clang changes from #111487.

Have you had any luck with this? I'm seeing a bunch of cross-compiling PRs from @Ericson2314 and wondering if these address the issue. #122399 should've addressed https://github.com/NixOS/nixpkgs/pull/111487/files#r624468743.

I know about autoconf (#111431, I've tried bumping it), not sure if there's anything else.

On a somewhat related note, GCC should work out of the box on the next rebase / merge into staging: #115235.
