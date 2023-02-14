From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_LibreSSL:_3.5.3_=E2=86=92_3.5.4,_3.6.1_?= =?utf-8?q?=E2=86=92_3.6.2?=
Date: Tue, 14 Feb 2023 19:39:04 +0000
Message-ID: <216202.c1430280263@nixpkgs.nixlore.dev>
In-Reply-To: <216202@nixpkgs.nixlore.dev>
References: <216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216202#issuecomment-1430280263
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feel free to add knownVulnerabilities to libressl_3_4

TIL about `knownVulnerabilities`, thanks for pointing this out, I added it.

@botovq pointed out in #216207 that the fix for the vulnerability that triggered the release is small and we might backport it, I’ll try that as well.
