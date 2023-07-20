From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened.nix crashes firefox
Date: Thu, 20 Jul 2023 09:00:54 +0000
Message-ID: <243554.c1643547984@nixpkgs.nixlore.dev>
In-Reply-To: <243554@nixpkgs.nixlore.dev>
References: <243554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243554#issuecomment-1643547984
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, build Firefox with `jemallocSupport = false` or try out `--enable-replace-malloc`. I have done the former, and it works, although I have not tried running Firefox with a hardened allocator. As for the latter, if someone tries it, and it works, it might be worth creating an issue and gathering input to see if it can be added to the default flags since if I recall correctly it just exploits linking tricks to make `LD_PRELOAD` work for replacing the allocator.
