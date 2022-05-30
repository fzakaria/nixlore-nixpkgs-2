From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchzip: extraPostFetch -> postFetch && tests
Date: Mon, 30 May 2022 03:02:39 +0000
Message-ID: <173430.c1140634165@nixpkgs.nixlore.dev>
In-Reply-To: <173430@nixpkgs.nixlore.dev>
References: <173430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173430#issuecomment-1140634165
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin IIUC this breaks packages which override `postFetch` e.g. fonts, since `args.postFetch` does an append instead of override.

https://github.com/NixOS/nixpkgs/pull/175381
