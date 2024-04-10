From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add "check cherry-picks" github action
Date: Wed, 10 Apr 2024 19:26:13 +0000
Message-ID: <172098.c2048285741@nixpkgs.nixlore.dev>
In-Reply-To: <172098@nixpkgs.nixlore.dev>
References: <172098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172098#issuecomment-2048285741
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's broken (https://github.com/NixOS/nixpkgs/pull/303184):
```
Commit 
  fatal: ambiguous argument '': unknown revision or path not in the working tree.
  Use '--' to separate paths from revisions, like this:
  'git <command> [<revision>...] -- [<file>...]'
  Error: Process completed with exit code 12[8](https://github.com/NixOS/nixpkgs/actions/runs/8636643882/job/23677013710#step:3:9).
```
