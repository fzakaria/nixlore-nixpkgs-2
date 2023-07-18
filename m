From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: make mix interpreter path absolute
Date: Tue, 18 Jul 2023 15:53:47 +0000
Message-ID: <244147.c1640498510@nixpkgs.nixlore.dev>
In-Reply-To: <244147@nixpkgs.nixlore.dev>
References: <244147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244147#issuecomment-1640498510
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit of digging regarding shebang limits and [found this](https://www.in-ulm.de/~mascheck/various/shebang/#length).

According to this page the limit on Linux is governed by `BINPRM_BUF_SIZE`, which was doubled to `256` [in 2019](https://github.com/torvalds/linux/commit/6eb3c3d0a52dca337e327ae8868ca1f44a712e02).
