From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: 0.8.3 -> 0.8.4
Date: Thu, 26 Nov 2020 01:04:55 +0000
Message-ID: <104037.c734015529@nixpkgs.nixlore.dev>
In-Reply-To: <104037@nixpkgs.nixlore.dev>
References: <104037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104037#issuecomment-734015529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 sorry, I cannot debug Darwin issues, but looking at the toybox code, the errors in question have been present in the codebase for up to six years now.
> 
> Maybe someone from @NixOS/darwin-maintainers can take a look at this?

Can you please mark it as broken on darwin? Then I merge it.

```nix
broken = stdenv.isDarwin;
```
