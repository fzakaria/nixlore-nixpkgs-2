From: "peeley" <peeley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] am2rlauncher: init at 2.3.0
Date: Fri, 17 Nov 2023 01:34:54 +0000
Message-ID: <253203.c1815608168@nixpkgs.nixlore.dev>
In-Reply-To: <253203@nixpkgs.nixlore.dev>
References: <253203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1815608168
X-GitHub-Login: peeley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also, the `Changelog` and `News` tabs don't work (they display: "TLS/SSL support not available; install glib-networking").
> 
> This means the wrapper is missing things.

We were actually able to get to the root cause of this ([see here](https://github.com/NixOS/nixpkgs/pull/253203#issuecomment-1801400100)), and it appears to be unrelated. I believe there's a separate PR to fix the issue on KDE ([link](https://github.com/NixOS/nixpkgs/pull/266234)).
