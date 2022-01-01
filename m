From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_elvish:_=E2=80=98daemon_is_not_supported_in_this_build?= =?utf-8?q?=E2=80=99?=
Date: Sat, 01 Jan 2022 22:04:02 +0000
Message-ID: <153034.c1003625516@nixpkgs.nixlore.dev>
In-Reply-To: <153034@nixpkgs.nixlore.dev>
References: <153034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153034#issuecomment-1003625516
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just came across this. It turns out that `excludedPackages` is ignored and so all packages get build and the new 'nodaemon' main overwrites the real main executable.

Fixed with #153110
