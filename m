From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findup: init at 1.0
Date: Fri, 22 Jul 2022 02:25:43 +0000
Message-ID: <154860.c1192113700@nixpkgs.nixlore.dev>
In-Reply-To: <154860@nixpkgs.nixlore.dev>
References: <154860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154860#issuecomment-1192113700
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-154860-2]$ ls
build.nix  logs  nixpkgs  report.json  report.md  results  shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-154860-2]$ cd results/

[nix-shell:~/.cache/nixpkgs-review/pr-154860-2/results]$ ./findup/bin/findup build.nix
/home/alice/.cache/nixpkgs-review/pr-154860-2
```
looks good to me.
