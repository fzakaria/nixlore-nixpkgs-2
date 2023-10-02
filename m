From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add missing nginx.8 manpage
Date: Mon, 02 Oct 2023 21:36:19 +0000
Message-ID: <258652.c1743803614@nixpkgs.nixlore.dev>
In-Reply-To: <258652@nixpkgs.nixlore.dev>
References: <258652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258652#issuecomment-1743803614
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`openresty` does not seem to use `nginx` source as is and pulls in docs via external derivation without too much space for a man page. I would say both packages need a bigger cleanup than I could quickly hack up in 5 minutes.
