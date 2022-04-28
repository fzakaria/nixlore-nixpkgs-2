From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Thu, 28 Apr 2022 12:14:43 +0000
Message-ID: <170346.c1112130590@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#issuecomment-1112130590
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @SuperSandro2000 BTW, would the name `fixSetuptoolsDepsHook` be a better name? I don't think we ever want to support PEP517/518 cases in this hook.
> 
> Maybe `relaxSetuptoolsVersionsHook`? We are not really "fixing" something per say.

The problem I have with `relax` in the name of the hook is that it can either relax or remove the deps. Maybe `FixSetuptoolsDepsVersionsHook` or just `setuptoolsDepsVersionsHook`?
