From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Sat, 23 Jul 2022 11:03:18 +0000
Message-ID: <181963.c1193106757@nixpkgs.nixlore.dev>
In-Reply-To: <181963@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#issuecomment-1193106757
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Oh well, I remembered my current derivation cannot pass `make check` with the latest ble.sh.~~

~~I'll add a new commit soon, and it should be broken because it does not pass a check phase. This seems to be caused by `make check` being not processed on interactive bash. I tried to force bash to run `make check` interactive mode but failed.
I hope any of you have some good ideas to fix it.~~

It seems to pass check phase on the current version of my derivation. It seems I messed up something in the past but fixed  later. Sorry to confuse you.

**EDIT**: Sorry again. It wasn't fixed actually. It is still failing on check phase.
