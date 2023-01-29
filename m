From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: 3.8 -> 3.9
Date: Sun, 29 Jan 2023 19:30:07 +0000
Message-ID: <213421.c1407749912@nixpkgs.nixlore.dev>
In-Reply-To: <213421@nixpkgs.nixlore.dev>
References: <213421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213421#issuecomment-1407749912
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks at least `groff` tests:
```
groff> FAIL: contrib/gdiffmk/tests/gdiffmk_tests.sh
groff> ============================================
groff> result.1 TEST FAILED
groff> 5c5
groff> < .mc |
groff> ---
groff> > file1 only
groff> 8d7
groff> < .mc
groff> 10d8
groff> < .mc +
```
Filed upstream report: https://savannah.gnu.org/bugs/index.php?63726

Switching to `draft` for now.
