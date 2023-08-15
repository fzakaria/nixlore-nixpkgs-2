From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 23.5 -> 23.6
Date: Tue, 15 Aug 2023 09:53:52 +0000
Message-ID: <248592.c1678681003@nixpkgs.nixlore.dev>
In-Reply-To: <248592@nixpkgs.nixlore.dev>
References: <248592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248592#issuecomment-1678681003
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `FAIL: rngtestjitter.sh` I wonder if this test is performance-sensitive. Could it be that something interferes with the test on your machine? If you happen to run tests in a VM, or there are other RNG-heavy tasks.
