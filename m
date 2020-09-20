From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Purity checking should also accept $TMP, $TMPDIR and $TEMP, $TEMPDIR
Date: Sun, 20 Sep 2020 16:14:10 +0000
Message-ID: <97597.r492204974@nixpkgs.nixlore.dev>
In-Reply-To: <97597@nixpkgs.nixlore.dev>
References: <97597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97597#pullrequestreview-492204974
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems good to me.  _The conflict is due to the previous version of this getting reverted._

I believe this can be merged to `staging` without further testing.  This new version "breaks" only a subset of `badPath` invocations in comparison to the previous version which turned out not to be _that_ bad (was in `master` and `release-20.09` for some time).

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
