From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_:otter:_NixOS_23.05_=E2=80=94_Feature_Freeze_&_Release_Bloc?= =?utf-8?q?kers?=
Date: Tue, 04 Apr 2023 05:57:01 +0000
Message-ID: <224457.c1495393406@nixpkgs.nixlore.dev>
In-Reply-To: <224457@nixpkgs.nixlore.dev>
References: <224457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224457#issuecomment-1495393406
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As for PHP, the only thing we *may* consider a blocker is this (removal of PHP 8.0): https://github.com/NixOS/nixpkgs/issues/224505

However, it's not super critical. Removing PHP 8.0 would be *nice* because the support for it from upstream will give it's last patches at end of November and then after that's it's EOL. So the supported versions will also get that same patches at the end of that month. And by that time, we should be about ready with a new release anyways and when the next set of PHP patches comes out (end of December), NixOS 23.05 is EOL anyways.
