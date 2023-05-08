From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: alacritty: `failed to find suitable GL configuration` when using nix on linux mint
Date: Mon, 08 May 2023 11:26:00 +0000
Message-ID: <230660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230660
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting `alacritty` on mint, it immediately spits out the error in the title

### Steps To Reproduce
Steps to reproduce the behavior:
1. install linux mint
2. install nix
3. 
```sh
michael@mint-cts:~$ nix-shell -p alacritty

[nix-shell:~]$ alacritty 
Error: failed to find suitable GL configuration.
Error: "Event loop terminated with code: 1"
```

### Expected behavior

alacritty should open up, no problems

### Screenshots

 ``

### Additional context

`glxgears` (from `apt`) works without a problem, I'm able to play videos and other things that require the GPU.

### Notify maintainers

@Br1ght0ne @mic92 @ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
michael@mint-cts:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-71-generic, Linux Mint, 21.1 (Vera), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230660
