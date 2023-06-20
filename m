From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: 0.4.0 -> 0.5.0
Date: Tue, 20 Jun 2023 15:56:47 +0000
Message-ID: <238773.r1488492755@nixpkgs.nixlore.dev>
In-Reply-To: <238773@nixpkgs.nixlore.dev>
References: <238773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238773#pullrequestreview-1488492755
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM; but you might want to add sehll completions for the other one supported:
```
./result/bin/qc completion    

Generate the autocompletion script for qc for the specified shell.
See each sub-command's help for details on how to use the generated script.

Usage:
  qc completion [command]

Available Commands:
  bash        generate the autocompletion script for bash
  fish        generate the autocompletion script for fish
  powershell  generate the autocompletion script for powershell
  zsh         generate the autocompletion script for zsh
```

Reviewed-by: Janik-Haag <Janik-Haag@users.noreply.github.com>
