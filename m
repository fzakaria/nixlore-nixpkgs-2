From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_=F0=9F=A6=9D_NixOS_22.11_-_Feature_Freeze_&_Release_Blocker?= =?utf-8?q?s?=
Date: Tue, 04 Oct 2022 21:12:36 +0000
Message-ID: <194208.c1267584071@nixpkgs.nixlore.dev>
In-Reply-To: <194208@nixpkgs.nixlore.dev>
References: <194208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194208#issuecomment-1267584071
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just created 1 PR to add the lua team to the list.
Not blocking per-se but nice to have:
- add some testing infra to lua https://github.com/NixOS/nixpkgs/pull/177556 , having it in the next release will make some stuff easier to backport
- The way buildNeovimPlugin works right now is really confusing (it ignores the generated source) and this  https://github.com/NixOS/nixpkgs/pull/190824 should fix it.

I am in charge of both and there should be no problem getting those finished for the release.
