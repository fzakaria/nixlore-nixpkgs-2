From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtss: 0.6.1 -> 0.6.2
Date: Sun, 13 Feb 2022 04:38:00 +0000
Message-ID: <159737.r880936112@nixpkgs.nixlore.dev>
In-Reply-To: <159737@nixpkgs.nixlore.dev>
References: <159737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159737#pullrequestreview-880936112
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good:
```
❯ /nix/store/a82zlq0xdwh1xqsz0ss3w0z3zgpw3jgs-rtss-0.6.2/bin/rtss --help
Usage:
  /nix/store/a82zlq0xdwh1xqsz0ss3w0z3zgpw3jgs-rtss-0.6.2/bin/rtss [options] [command] [args...]

OPTIONS
  -h, --help      display this help text and exit
  -v, --version   display version information and exit
  --sortable      use sortable timestamp format
  --pty, --tty    execute commands in a pseudo-terminal

Annotate stdin or given command with elapsed time between lines.
```

Reviewed-by: djanatyn <djanatyn@users.noreply.github.com>
