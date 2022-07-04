From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkov: 2.1.20 -> 2.1.25
Date: Mon, 04 Jul 2022 12:11:20 +0000
Message-ID: <180094.c1173746175@nixpkgs.nixlore.dev>
In-Reply-To: <180094@nixpkgs.nixlore.dev>
References: <180094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180094#issuecomment-1173746175
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird, but the installed binary doesn't have `+x` on it:
```
[nix-shell:~/.cache/nixpkgs-review/pr-180094]$ ls -la results/checkov/bin/
total 8
dr-xr-xr-x 1 viraptor viraptor  36 Jan  1  1970 .
dr-xr-xr-x 1 viraptor viraptor  34 Jan  1  1970 ..
-r--r--r-- 1 viraptor viraptor 284 Jan  1  1970 checkov
-r--r--r-- 1 viraptor viraptor 943 Jan  1  1970 checkov.cmd
```

Does it need a fix in `postInstall`?
