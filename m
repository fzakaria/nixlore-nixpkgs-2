From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: fix builds on x86_64-darwin
Date: Thu, 29 Sep 2022 20:41:38 +0000
Message-ID: <193533.c1262791803@nixpkgs.nixlore.dev>
In-Reply-To: <193533@nixpkgs.nixlore.dev>
References: <193533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193533#issuecomment-1262791803
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The failure was due to a known nix bug with sandboxing.
> 
> Just for posterity, logs/what bug? (I'd build myself but I can't at the moment and figure you have them on hand :)

This one https://github.com/NixOS/nix/issues/2311
