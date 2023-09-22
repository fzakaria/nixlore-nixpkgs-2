From: "grnqrtr" <grnqrtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.pop-shell: fix executables
Date: Fri, 22 Sep 2023 14:19:42 +0000
Message-ID: <158724.c1731506399@nixpkgs.nixlore.dev>
In-Reply-To: <158724@nixpkgs.nixlore.dev>
References: <158724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158724#issuecomment-1731506399
X-GitHub-Login: grnqrtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this is already merged, but I am running NixOS on unstable channel and am still running into the issue where I can't change the "Active Hint Color", however, I am able to open the "Floating Window Exceptions" dialog.

```
[grnqrtr@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.2, NixOS, 23.11 (Tapir), 23.11pre524605.3a2786eea085`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
