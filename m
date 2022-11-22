From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bun fails at startup
Date: Tue, 22 Nov 2022 14:38:29 +0000
Message-ID: <202331.c1323776334@nixpkgs.nixlore.dev>
In-Reply-To: <202331@nixpkgs.nixlore.dev>
References: <202331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202331#issuecomment-1323776334
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly this works fine on my laptop, running also running nixos:

```console
$ nix-shell -p bun

[nix-shell:~]$ bun
bun: a fast bundler, transpiler, JavaScript Runtime and package manager for web software.

  dev       ./a.ts ./b.jsx        Start a bun Dev Server
  bun       ./a.ts ./b.jsx        Bundle dependencies of input files into a .bun

  create    next ./app            Start a new project from a template (bun c)
  run       test                  Run a package.json script or executable
  install                         Install dependencies for a package.json (bun i)
  add       astro                 Add a dependency to package.json (bun a)
  remove    browserify            Remove a dependency from package.json (bun rm)

  upgrade                         Get the latest version of bun
  completions                     Install shell completions for tab-completion
  discord                         Open bun's Discord server
  help                            Print this help menu

[nix-shell:~]$
exit
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.05 (Quokka), 22.05.3977.f09ad462c5a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
