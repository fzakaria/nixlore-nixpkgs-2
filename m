From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ronn:_0.7.3_=E2=86=92_0.9.1?=
Date: Wed, 07 Sep 2022 12:35:41 +0000
Message-ID: <169617.c1239332811@nixpkgs.nixlore.dev>
In-Reply-To: <169617@nixpkgs.nixlore.dev>
References: <169617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169617#issuecomment-1239332811
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we wanted to guarantee backwards compatibility we could not ever remove anything, which would soon make Nixpkgs unmaintainable. Unless the fork obviously means to go a separate way, it is really no different from the upstream project changing maintainers, so it makes little sense to preserve the old version with defunct upstream. Especially when we had an evidence of the fork being compatible in the form of other distros making the switch a long time ago without any reported issues.
