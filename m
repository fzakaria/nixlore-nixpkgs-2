From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't find shared libraries (on master)
Date: Tue, 25 May 2021 13:44:45 +0000
Message-ID: <124368.c847883226@nixpkgs.nixlore.dev>
In-Reply-To: <124368@nixpkgs.nixlore.dev>
References: <124368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124368#issuecomment-847883226
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me 
```
nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/refs/heads/master.tar.gz -p discord

Discord

Discord 0.0.15
(node:519239) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
Starting app.
Starting updater.
[Modules] Modules initializing
[Modules] Distribution: remote
[Modules] Host updates: enabled
[Modules] Module updates: enabled
[Modules] Module install path: /home/user/.config/discord/0.0.15/modules
[Modules] Module installed file path: /home/user/.config/discord/0.0.15/modules/installed.json
[Modules] Module download path: /home/user/.config/discord/0.0.15/modules/pending
[Modules] No updates to install
[Modules] Checking for host updates.
[Modules] Host is up to date.
[Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
[Modules] No module updates available.
```

```
 nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.16-zen1, NixOS, 21.11pre291991.ea7d4aa9b82 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(root): `"nixos-21.11pre291991.ea7d4aa9b82"`
 - channels(user): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
