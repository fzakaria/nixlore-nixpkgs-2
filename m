From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-04-18
Date: Mon, 24 Apr 2023 07:07:36 +0000
Message-ID: <226795.c1519504178@nixpkgs.nixlore.dev>
In-Reply-To: <226795@nixpkgs.nixlore.dev>
References: <226795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226795#issuecomment-1519504178
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _thought_ that the issue happens just because in stdenv bootstrapping there's some old package used which doesn't support the flag properly, assuming that in the final stdenv it's OK.  (and thought that the commit didn't change behavior of final stdenv)

On x86_64-darwin even stdenv didn't build.
