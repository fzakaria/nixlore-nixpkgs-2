From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] D compiler update
Date: Sat, 11 Sep 2021 22:57:09 +0000
Message-ID: <135905.c917497975@nixpkgs.nixlore.dev>
In-Reply-To: <135905@nixpkgs.nixlore.dev>
References: <135905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135905#issuecomment-917497975
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Sorry for the late update. The failing test `runnable/test15779.d` works fine with locally built dmd, druntime, and Phobos, but the build from this branch keeps failing. I'll have to dig in.~~
Nevermind, locally built one still fails:
```
fish: “test_results/runnable/test15779…” terminated by signal SIGBUS (Misaligned address error)
```
