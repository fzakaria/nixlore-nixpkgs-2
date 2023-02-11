From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quartus-prime-lite : add missing library and refactor
Date: Sat, 11 Feb 2023 14:03:37 +0000
Message-ID: <197742.c1426778123@nixpkgs.nixlore.dev>
In-Reply-To: <197742@nixpkgs.nixlore.dev>
References: <197742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197742#issuecomment-1426778123
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fix quartus-prime-lite error "missing library libcrypt.so.1"

In the meantime that change was landed via another PR.

> Code refactoring was also applied

Not only refactors, but changes the package function signature, so it might break user code. Please add rationale for the refactoring in the commit message.
