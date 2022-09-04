From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch-bower: 0.13 -> 1.0
Date: Sun, 04 Sep 2022 10:44:15 +0000
Message-ID: <188787.c1236309285@nixpkgs.nixlore.dev>
In-Reply-To: <188787@nixpkgs.nixlore.dev>
References: <188787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188787#issuecomment-1236309285
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should `notmuch` be a runtime dependency?
```
[nix-shell:~/.cache/nixpkgs-review/pr-188787]$ ./results/notmuch-bower/bin/bower 
/bin/sh: line 1: exec: notmuch: not found
Errors in configuration file:
process returned with exit code 127
could not derive default from_address from .notmuch-config
```
