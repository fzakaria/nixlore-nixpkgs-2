From: "tc-kaluza" <tc-kaluza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] insulator2: init at 2.12.2
Date: Fri, 29 Sep 2023 16:03:54 +0000
Message-ID: <256675.c1741125510@nixpkgs.nixlore.dev>
In-Reply-To: <256675@nixpkgs.nixlore.dev>
References: <256675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256675#issuecomment-1741125510
X-GitHub-Login: tc-kaluza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This could just be a problem for me for some reason, but just in case, you haven't somehow disabled sandboxing?

Actually, it's enabled

```
cat /etc/nix/nix.conf --plain | grep "sandbox"

extra-sandbox-paths =
sandbox = true
sandbox-fallback = false

```
I assume this should be disabled when testing packages? btw, I really appreciate all the help 😅
