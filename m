From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_magma:_2.5.4_=E2=86=92_2.6.2?=
Date: Thu, 21 Apr 2022 04:25:51 +0000
Message-ID: <169520.c1104694423@nixpkgs.nixlore.dev>
In-Reply-To: <169520@nixpkgs.nixlore.dev>
References: <169520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169520#issuecomment-1104694423
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From looking at magma CMakeList it seems like that file wasn´t removed and is an artifact during compilation.

Also seems like upstream added a proper install to the Makefile/CMakeList so the custom installPhase seems no longer necesarry. Will test pytorchWithCuda with a magma build of 2.6.2 without the current installPhase and also seems like pytorch is a couple of commits before 2.6.2 tag so it seems unlikely that an incompatibility was introduced upstream.
