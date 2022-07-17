From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Sun, 17 Jul 2022 14:52:50 +0000
Message-ID: <172452.c1186540464@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#issuecomment-1186540464
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the following under `x86_64-linux`:

- check in a nix-shell with additional dependencies
- verify that this doesn't involuntarily break linking when used with rust: I can't verify that, but I tested it with various projects that link with shared libraries (sqlite3, openssl, gtk, adwaita) and it worked flawlessly in my tests.
