From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should also accept $TMP, $TMPDIR and $TEMP, $TEMPDIR
Date: Wed, 09 Sep 2020 20:54:05 +0000
Message-ID: <97597.c689816234@nixpkgs.nixlore.dev>
In-Reply-To: <97597@nixpkgs.nixlore.dev>
References: <97597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97597#issuecomment-689816234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick thought: if we go for such a long positive list, wouldn't it be easier to just reject `/usr/**` and `/lib/**`?  EDIT: perhaps it would be less clean.
