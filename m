From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 14:34:28 +0000
Message-ID: <133350.c896082948@nixpkgs.nixlore.dev>
In-Reply-To: <133350@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#issuecomment-896082948
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I misremembered. We do actually heavily rely on the extension in the current unpack:
https://github.com/NixOS/nixpkgs/blob/d262033730e37f1fdde37692d22d9017903516e6/pkgs/stdenv/generic/setup.sh#L833-L841

Btw, this PR is a variation of #118662. Which suggests that there is some interest in the issue.
