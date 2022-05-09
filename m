From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorg Nixpkgs --- rip off bandaid approach
Date: Mon, 09 May 2022 13:16:00 +0000
Message-ID: <172008.c1121088648@nixpkgs.nixlore.dev>
In-Reply-To: <172008@nixpkgs.nixlore.dev>
References: <172008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172008#issuecomment-1121088648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * No `.override` `.overrideAttrs` `.extend` or similar. If you want something different, you need to rebuild the fixed point manually.
> 
> This is a radical shift that would make many "minor" overrides quite a bit more annoying, in addition to other breakage. But I think it would also put us on a much firmer, more sustainable foundation. Any idea how we get there incrementally?

That's one of the main selling points of nix/nixpkgs.
