From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xpra: 4.3.2 -> 4.3.3
Date: Thu, 12 May 2022 10:37:14 +0000
Message-ID: <172682.c1124833694@nixpkgs.nixlore.dev>
In-Reply-To: <172682@nixpkgs.nixlore.dev>
References: <172682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172682#issuecomment-1124833694
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to run `xpra start` and `xpra attach` and run an xterm.

Other non-fatal issues I noticed:
- utility scripts get put into bin instead of libexec
- Tries to search python prefix for apps. Some parts of the code search this path, others appear to properly check XDG_DATA_DIRS.
`FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/01kia41csjia67pry1rv828i9pvnnqfq-python3-3.9.12/share/applications'`
