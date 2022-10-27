From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper/setup-hook.sh: remove duplicate flags in NIX_CFLAGS_COMPILE
Date: Thu, 27 Oct 2022 07:28:09 +0000
Message-ID: <191724.c1293107517@nixpkgs.nixlore.dev>
In-Reply-To: <191724@nixpkgs.nixlore.dev>
References: <191724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191724#issuecomment-1293107517
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops... correction: `grep -q -F " $1/include "` in `" $NIX_CFLAGS_COMPILE "`
