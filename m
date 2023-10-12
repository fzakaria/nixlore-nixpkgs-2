From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sphinxHook: Avoid propagating sphinx
Date: Thu, 12 Oct 2023 01:07:57 +0000
Message-ID: <258223.c1758759442@nixpkgs.nixlore.dev>
In-Reply-To: <258223@nixpkgs.nixlore.dev>
References: <258223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258223#issuecomment-1758759442
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice to know this fixed things for you!
> 
> Also, just realized that I was waiting for ofborg to build the packages but it only builds explicit packages, and this is a hook. For now I'll mark this as ready and see if anyone else has any comments.

It would be built if you used `python311Packages` instead of `python3Packages` in the commit name

@ofborg build python311Packages.sphinxHook
