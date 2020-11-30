From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Mon, 30 Nov 2020 05:12:24 +0000
Message-ID: <89433.c735549462@nixpkgs.nixlore.dev>
In-Reply-To: <89433@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#issuecomment-735549462
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 thank you for teaching me about how to do shell completions.
I built it and verified it's working
```bash
❯ tree result
result
├── bin
│   └── rbenv -> ../libexec/rbenv
├── libexec
│   ├── rbenv
│   ├── rbenv-commands
│   ├── rbenv-completions
│   ├── rbenv-exec
│   ├── rbenv-global
│   ├── rbenv-help
│   ├── rbenv-hooks
│   ├── rbenv-init
│   ├── rbenv-local
│   ├── rbenv-prefix
│   ├── rbenv-realpath.dylib
│   ├── rbenv-rehash
│   ├── rbenv-root
│   ├── rbenv-shims
│   ├── rbenv-sh-rehash
│   ├── rbenv-sh-shell
│   ├── rbenv---version
│   ├── rbenv-version
│   ├── rbenv-version-file
│   ├── rbenv-version-file-read
│   ├── rbenv-version-file-write
│   ├── rbenv-version-name
│   ├── rbenv-version-origin
│   ├── rbenv-versions
│   ├── rbenv-whence
│   └── rbenv-which
└── share
    ├── bash-completion
    │   └── completions
    │       └── rbenv.bash
    └── zsh
        └── site-functions
            └── _rbenv

 ./result/bin/rbenv
rbenv 1.1.2
Usage: rbenv <command> [<args>]

Some useful rbenv commands are:
   commands    List all available rbenv commands
   local       Set or show the local application-specific Ruby version
   global      Set or show the global Ruby version
   shell       Set or show the shell-specific Ruby version
   rehash      Rehash rbenv shims (run this after installing executables)
   version     Show the current Ruby version and its origin
   versions    List installed Ruby versions
   which       Display the full path to an executable
   whence      List all Ruby versions that contain the given executable

See `rbenv help <command>' for information on a specific command.
For full documentation, see: https://github.com/rbenv/rbenv#readme

❯ ./result/bin/rbenv version
system (set by /home/fmzakari/.rbenv/version)

❯ ./result/bin/rbenv help version
Usage: rbenv version

Shows the currently selected Ruby version and how it was
selected. To obtain only the version string, use `rbenv
version-name'.
```
