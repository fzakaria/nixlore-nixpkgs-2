From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[staging]_binutils:_2.35.1_=E2=86=92_2.35.2?=
Date: Sun, 17 Oct 2021 20:36:07 +0000
Message-ID: <142012.c945190751@nixpkgs.nixlore.dev>
In-Reply-To: <142012@nixpkgs.nixlore.dev>
References: <142012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142012#issuecomment-945190751
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @r-burns / @lovesegfault:

it seems like there was a patch committed for CVE-2020-35448 in the nixpkgs tree; since it currently applies and I am not familiar with the patch nor upstream I am inclined to leave it there.

As for CVE-2021-3487, as per the nix expression warning on no fetchpatch usage, should I commit only the source changes and skip the ChangeLog changes?
