From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: fix meta
Date: Thu, 10 Feb 2022 02:07:29 +0000
Message-ID: <158844.c1034415120@nixpkgs.nixlore.dev>
In-Reply-To: <158844@nixpkgs.nixlore.dev>
References: <158844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158844#issuecomment-1034415120
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird, this was 0 rebuilds on aarch64-darwin:

```
$ nix-env --option system aarch64-darwin -f /Users/jon/.cache/nixpkgs-review/pr-158844/nixpkgs -qaP --xml --out-path --show-trace --meta
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/158844

$ nix-shell /Users/jon/.cache/nixpkgs-review/pr-158844/shell.nix
```
