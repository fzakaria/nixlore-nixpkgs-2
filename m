From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sapling: fix on macOS
Date: Tue, 29 Nov 2022 17:49:00 +0000
Message-ID: <202754.c1331051301@nixpkgs.nixlore.dev>
In-Reply-To: <202754@nixpkgs.nixlore.dev>
References: <202754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202754#issuecomment-1331051301
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I found out that this is a Python 3.10 related bug, so I downgraded this package to use Python 3.8 instead. It now works on macOS.
> 
> @lf- Curious, what was the source of the incompatibility with 3.10 on macOS?

Issue linked above: it's a silent segmentation fault. a fix has been sent for review internally apparently but I'm not sure when it will come out.
