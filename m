From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_drone:_1.6.5_=E2=86=92_1.9.0?=
Date: Wed, 22 Jul 2020 22:38:35 +0000
Message-ID: <93681.c662732388@nixpkgs.nixlore.dev>
In-Reply-To: <93681@nixpkgs.nixlore.dev>
References: <93681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93681#issuecomment-662732388
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[nix-shell:~/.cache/nixpkgs-review/pr-93681-1]$ ./results/drone/bin/drone-
drone-agent       drone-controller  drone-server

[nix-shell:~/.cache/nixpkgs-review/pr-93681-1]$ ./results/drone/bin/drone-agent --help
Usage of ./results/drone/bin/drone-agent:
  -env-file string
    	Read in a file of environment variables (default ".env")

[nix-shell:~/.cache/nixpkgs-review/pr-93681-1]$ ./results/drone/bin/drone-controller --help
{"error":"strconv.ParseInt: parsing \"\": invalid syntax","level":"fatal","msg":"cannot parse stage ID","time":"2020-07-22T17:38:05-05:00"}

[nix-shell:~/.cache/nixpkgs-review/pr-93681-1]$ ./results/drone/bin/drone-server --help
Usage of ./results/drone/bin/drone-server:
  -env-file string
    	Read in a file of environment variables (default ".env")
```
