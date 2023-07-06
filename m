From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalafmt: 3.7.5 -> 3.7.7
Date: Thu, 06 Jul 2023 16:09:29 +0000
Message-ID: <241407.r1516882221@nixpkgs.nixlore.dev>
In-Reply-To: <241407@nixpkgs.nixlore.dev>
References: <241407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241407#pullrequestreview-1516882221
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

On NixOS x86_64

```
1 package built:
scalafmt

warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/g8kj01jc68jg84n01xv1vb62pjaa780h-scalafmt-3.7.7.drv^*'
$ /nix/store/q6r9kwmidiy6wx1w1nf3ff0q40sfq4dg-nix-2.15.1/bin/nix-shell /home/fabian/.cache/nixpkgs-review/pr-241407/shell.nix

[nix-shell:~/.cache/nixpkgs-review/pr-241407]$ scalafmt --version
scalafmt 3.7.7
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
