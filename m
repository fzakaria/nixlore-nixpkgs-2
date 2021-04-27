From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripgrep[-all]: add meta.mainProgram
Date: Tue, 27 Apr 2021 20:39:39 +0000
Message-ID: <120893.c827914558@nixpkgs.nixlore.dev>
In-Reply-To: <120893@nixpkgs.nixlore.dev>
References: <120893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120893#issuecomment-827914558
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat!
```
~/nixpkgs pr/120893
❯ nix run .#ripgrep
error: The following required arguments were not provided:
    <PATTERN>

USAGE:

    rg [OPTIONS] PATTERN [PATH ...]
    rg [OPTIONS] [-e PATTERN ...] [-f PATTERNFILE ...] [PATH ...]
    rg [OPTIONS] --files [PATH ...]
    rg [OPTIONS] --type-list
    command | rg [OPTIONS] PATTERN

For more information try --help


~/nixpkgs pr/120893
❯ nix run .#ripgrep-all
ripgrep-all 0.9.6
https://github.com/phiresky/ripgrep-all
rga: ripgrep, but also search in PDFs, E-Books, Office documents, zip, tar.gz, etc.

USAGE:
    ripgrep-all [FLAGS] [OPTIONS]

FLAGS:
        --rga-accurate         Use more accurate but slower matching by mime type
    -h, --help                 Prints help information
        --rga-list-adapters    List all known adapters
        --rga-no-cache         Disable caching of results
        --rg-help              Show help for ripgrep itself
        --rg-version           Show version of ripgrep itself
    -V, --version              Prints version information

OPTIONS:
        --rga-adapters=<adapters>...
            Change which adapters to use and in which priority order (descending)


-h shows a concise overview, --help shows more detail and advanced options.

All other options not shown here are passed directly to rg, especially [PATTERN] and [PATH ...]
```
