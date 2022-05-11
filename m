From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyctl: add installCheckPhase to test binary successfully runs after build
Date: Wed, 11 May 2022 04:03:54 +0000
Message-ID: <172428.c1123158991@nixpkgs.nixlore.dev>
In-Reply-To: <172428@nixpkgs.nixlore.dev>
References: <172428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172428#issuecomment-1123158991
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ grep -Fw "0.0.323" - <<< "flyctl v0.0.323 linux/amd64 Commit: v0.0.323 BuildDate: 1970-01-01T00:00:00Z"

[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ echo $?
1

[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ grep -Fw "v0.0.323" - <<< "flyctl v0.0.323 linux/amd64 Commit: v0.0.323 BuildDate: 1970-01-01T00:00:00Z"
flyctl v0.0.323 linux/amd64 Commit: v0.0.323 BuildDate: 1970-01-01T00:00:00Z

[nix-shell:~/.cache/nixpkgs-review/pr-172428-2]$ echo $?
0
```
