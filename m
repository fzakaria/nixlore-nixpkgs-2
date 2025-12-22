From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scan-build from libclang unable to find ccc-analyzer
Date: Mon, 22 Dec 2025 13:09:29 +0000
Message-ID: <151367.c3682038677@nixpkgs.nixlore.dev>
In-Reply-To: <151367@nixpkgs.nixlore.dev>
References: <151367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151367#issuecomment-3682038677
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably unrelated, but I've stumbled upon
```
scan-build: 'ccc-analyzer' does not exist
```
when trying to run
```
ninja -C builddir scan-build
```

Successfully solved this by adding `pkgs.clang-analyzer` to my devShell.
