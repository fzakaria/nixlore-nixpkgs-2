From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rss2email: 3.12.1 -> 3.13
Date: Sat, 03 Apr 2021 00:11:11 +0000
Message-ID: <118371.c812761490@nixpkgs.nixlore.dev>
In-Reply-To: <118371@nixpkgs.nixlore.dev>
References: <118371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118371#issuecomment-812761490
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just took advantage of r-rmcgibbo to actually run the tests, which for some reason appeared to not be run before

### nixpkgs-check report

**version:** `nixpkgs-check v0.1.0` on NixOS 21.05, sandbox = "true"
**packages declared changed:** {"rss2email"}
**manual tests declared performed:**
 * ✔ built on NixOS
 * 😢 not built on MacOS
 * 😢 not built on Other Linux distributions
 * I ran the NixOS test manually

**complies with contributing.md:** ✔ yes
**package rss2email:** ✔ continued building
**closure size for rss2email:** ✔ increased by 7.8 KB, from 98.9 MB to 99.0 MB
**tests of rss2email:**
  * *updated tests:*
    * ✔ smoke-test continued running successfully


**binaries of rss2email:**
  * *updated binaries:*
    * 😢 .r2e-wrapped was not run
    * ✔ r2e continued running successfully
