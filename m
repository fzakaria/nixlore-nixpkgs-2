From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2x import slowdown in latest derivation of Python for macOS with nixpkgs-unstable
Date: Thu, 03 Jun 2021 17:53:42 +0000
Message-ID: <118810.c854066193@nixpkgs.nixlore.dev>
In-Reply-To: <118810@nixpkgs.nixlore.dev>
References: <118810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118810#issuecomment-854066193
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unoptimized bytecode is no longer included because it cannot be generated reproducibly (upstream issue https://bugs.python.org/issue34722).

That issue is already negated by our `PYTHONHASHSEED=0`, no?
