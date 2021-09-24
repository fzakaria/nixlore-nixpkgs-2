From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libomxil-bellagio: fix build failures against -fno-common compiler
Date: Fri, 24 Sep 2021 07:34:03 +0000
Message-ID: <137502.c926411881@nixpkgs.nixlore.dev>
In-Reply-To: <137502@nixpkgs.nixlore.dev>
References: <137502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137502#issuecomment-926411881
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gcc-10 will change the default

Nit comment: we use gcc 10 by default already, but it was decided to put `-fcommon` into the default flags for the time being, because this issue was far common.

Do I understand it right that this patch is your own and upstream remains unfixed?  If so, it would be nice to notify them at least, though I believe this simple PR doesn't need to wait for that (I write primarily C for work).
