From: "flanfly" <flanfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kitty terminfo
Date: Thu, 14 Sep 2023 14:23:52 +0000
Message-ID: <255121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255121
X-GitHub-Login: flanfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running a nix-shell environment with kitty and tmux starting tmux with TERM=xterm-kitty results in `missing or unsuitable terminal: xterm-kitty`. On deb or rpm based distros the terminfo data comes with the kitty package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open kitty, ssh into a system with nix installed.
2. nix-shell -p neovim -p tmux -p kitty
3. tmux

### Expected behavior
tmux starts.

### Additional context
I installed nix using the single user install (but with global /nix store) in Ubuntu 22.04.3.

### Notify maintainers
@tex @rvolosatovs @Luflosi @adamcstephens

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/896332rjx4f470lksz06l7vanb6b9j2k-nix-info
copying path '/nix/store/896332rjx4f470lksz06l7vanb6b9j2k-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-83-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/kai/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255121
