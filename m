From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nvidia=5Fx11:_390.147_=E2=86=92_390.151,_470.10?= =?utf-8?q?3.01_=E2=86=92_470.129.06,_510.68.02_=E2=86=92_515.48.07?=
Date: Thu, 02 Jun 2022 17:48:51 +0000
Message-ID: <173859.c1145137957@nixpkgs.nixlore.dev>
In-Reply-To: <173859@nixpkgs.nixlore.dev>
References: <173859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173859#issuecomment-1145137957
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we backport this to `release-22.05` BTW thinking ?

Considering this fixes compatibility with linux 5.18 and that version is included in the 22.05 release, it probably should be backported so the included versions of linux have working drivers
