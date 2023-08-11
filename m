From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: fix build by restoring p11-kit module installation path
Date: Fri, 11 Aug 2023 14:29:50 +0000
Message-ID: <248103.c1674888377@nixpkgs.nixlore.dev>
In-Reply-To: <248103@nixpkgs.nixlore.dev>
References: <248103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248103#issuecomment-1674888377
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It can't be moved to postPatch, autoreconfHook has to run first.
> 
> You can patch `configure.ac` which is in turn used to generate `configure`.

Done
