From: "leon-barrett" <leon-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Wed, 29 Mar 2023 19:26:12 +0000
Message-ID: <223518.c1489179449@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1489179449
X-GitHub-Login: leon-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on a single channel. I am on unstable (https://nixos.org/channels/nixos-unstable), and my Pleroma fails with the same error.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.05 (Stoat), 23.05pre468444.4bb072f0a8b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Here are my Pleroma logs: [pleroma-log.txt](https://github.com/NixOS/nixpkgs/files/11104769/pleroma-log.txt)

I have not run strace, as I'm not quite as advanced, and I don't know how to debug erlang. If it would be helpful, I can try to get specific debugging information when I have free time.
