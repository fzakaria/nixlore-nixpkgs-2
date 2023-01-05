From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: Treat any build/target host as non-local
Date: Thu, 05 Jan 2023 00:41:05 +0000
Message-ID: <148921.c1371595241@nixpkgs.nixlore.dev>
In-Reply-To: <148921@nixpkgs.nixlore.dev>
References: <148921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148921#issuecomment-1371595241
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken passing `-L` flag:

```
$ nixos-rebuild -L --target-host root@azazel.ogion.cz --build-host localhost --flake /home/jtojnar/Projects/nixfiles#azazel switch
building the system configuration...
error: unknown flag '-L'
Try 'nix-store --help' for more information.
```
