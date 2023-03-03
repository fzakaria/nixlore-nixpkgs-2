From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.python-lz4` build failure on x86_64-linux as of `58227ccc`
Date: Fri, 03 Mar 2023 23:17:00 +0000
Message-ID: <219147.c1454252015@nixpkgs.nixlore.dev>
In-Reply-To: <219147@nixpkgs.nixlore.dev>
References: <219147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219147#issuecomment-1454252015
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela I tried building using same commit and it works for me
```
 git checkout  58227cc
Note: switching to '58227cc'.

You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.

If you want to create a new branch to retain commits you create, you may
do so (now or later) by using -c with the switch command. Example:

  git switch -c <new-branch-name>

Or undo this operation with:

  git switch -

Turn off this advice by setting config variable advice.detachedHead to false

HEAD is now at 58227cccc64 Merge pull request #219094 from r-ryantm/auto-update/lagrange-tui

[kirillvr@shinseikai:~/nixpkgs]$ nix-build -A python39Packages.python-lz4
/nix/store/lwv5iwq85d6dzh95lpf52q7mjw1mqs7q-python3.9-python-lz4-4.3.2
```
```
nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.14, NixOS, 23.05 (Stoat), 23.05.20230303.5ba0152`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(kirillvr): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
