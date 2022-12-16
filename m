From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfxreconstruct: init at 0.9.15
Date: Fri, 16 Dec 2022 10:49:05 +0000
Message-ID: <202858.r1220641489@nixpkgs.nixlore.dev>
In-Reply-To: <202858@nixpkgs.nixlore.dev>
References: <202858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202858#pullrequestreview-1220641489
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```console
╭─pedrohlc at desktop in /tmp
╰─λ gfxrecon.py --help
usage: gfxrecon.py [-h] command ...

GFXReconstruct utility launcher.

positional arguments:
  command     Command to execute. Valid options are [capture, compress, extract, info, optimize, replay]
  args        Command-specific argument list. Specify -h after command name for command help.

options:
  -h, --help  show this help message and exit
╭─pedrohlc at desktop in /tmp
╰─λ gfxrecon.py capture --help
usage: gfxrecon-capture.py [-h]
                           [-w dir]
                           [-o captureFile]
                           [-f captureFrames]
                           [--no-file-timestamp]
                           [--trigger {F1-F12,TAB,CTRL}]
                           [--trigger-frames frameCount]
                           [--compression-type {LZ4,ZLIB,ZSTD,NONE}]
                           [--file-flush]
                           [--log-level {debug,info,warn,error,fatal}]
                           [--log-file <file>]
                           [--memory-tracking-mode {page_guard,assisted,unassisted}]
                           <program> [<programArgs>]

Create a capture of a Vulkan program.
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
