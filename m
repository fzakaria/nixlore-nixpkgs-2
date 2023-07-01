From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyenv: init at 2.3.21
Date: Sat, 01 Jul 2023 22:59:47 +0000
Message-ID: <239499.c1616172586@nixpkgs.nixlore.dev>
In-Reply-To: <239499@nixpkgs.nixlore.dev>
References: <239499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239499#issuecomment-1616172586
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for pointing me to that attempt, I had not seen it before. Its implementation doesn't look too different from mine except that the (major) version is different.

It prompted me to do a more thorough end-to-end test, and I'm able to get it to work on my macOS system. The default `PYENV_ROOT` seems to be `~/.pyenv`, and indeed Python is installed there and can be used.
