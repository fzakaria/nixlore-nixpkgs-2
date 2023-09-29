From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-unwrapped: 115.3.0 -> 115.3.1
Date: Fri, 29 Sep 2023 21:10:29 +0000
Message-ID: <258102.c1741493132@nixpkgs.nixlore.dev>
In-Reply-To: <258102@nixpkgs.nixlore.dev>
References: <258102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258102#issuecomment-1741493132
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, what a release frequency lately.  This one is primarily for the libvpx fix, but that should not apply to our compiled thunderbird at all and instead it's fixed by #257941 (even if VP8 video stream are that much relevant here).
