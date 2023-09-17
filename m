From: "FrankelJb" <FrankelJb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Sun, 17 Sep 2023 05:53:47 +0000
Message-ID: <254614.c1722400172@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-1722400172
X-GitHub-Login: FrankelJb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm experiencing the same problem. meta output below. Happy to share any other outputs that can help to troubleshoot

```
› nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/9incrwprw2s90minyy0gpmwbxmrkcx1v-source`
```
