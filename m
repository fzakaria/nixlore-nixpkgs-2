From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_LibreSSL:_3.5.3_=E2=86=92_3.5.4,_3.6.1_?= =?utf-8?q?=E2=86=92_3.6.2?=
Date: Tue, 14 Feb 2023 20:04:53 +0000
Message-ID: <216202.c1430307845@nixpkgs.nixlore.dev>
In-Reply-To: <216202@nixpkgs.nixlore.dev>
References: <216202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216202#issuecomment-1430307845
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported the fix to `libressl_3_4`, so _that_ one should be mitigated ... should we keep the `knownVulnerabilities` then? I see a few other places in Nixpkgs that have `knownVulnerabilities` with just “support ended”, and that we backported the patch this time is no guarantee that no other issues will come to light in the future we that can’t address so easily, or just miss. @ajs124 what would you recommend?
