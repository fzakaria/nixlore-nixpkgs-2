From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_iosevka:_15.6.3_=E2=86=92_17.1.0?=
Date: Sat, 28 Jan 2023 23:34:02 +0000
Message-ID: <213243.c1407511599@nixpkgs.nixlore.dev>
In-Reply-To: <213243@nixpkgs.nixlore.dev>
References: <213243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213243#issuecomment-1407511599
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if we do need the node package, can we build it using `buildNpmPackage` and drop it from `nodePackages` instead?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#buildnpmpackage-javascript-buildnpmpackage
