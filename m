From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitter: init at unstable-2021-07-18
Date: Fri, 23 Jul 2021 19:01:14 +0000
Message-ID: <131255.r714052066@nixpkgs.nixlore.dev>
In-Reply-To: <131255@nixpkgs.nixlore.dev>
References: <131255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131255#pullrequestreview-714052066
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Maybe I'm doing it wrong but the executable does not seem to work properly:
```
[nix-shell:~/.cache/nixpkgs-review/pr-131255]$ nitter
io.nim(849)              readFile
Error: unhandled exception: cannot open: public/md/about.md [IOError]

[nix-shell:~/.cache/nixpkgs-review/pr-131255]$ nitter --help
io.nim(849)              readFile
Error: unhandled exception: cannot open: public/md/about.md [IOError]
```
