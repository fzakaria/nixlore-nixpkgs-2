From: "boxmein" <boxmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'beautifulsoup4' fails to install on macOS
Date: Thu, 10 Feb 2022 17:42:51 +0000
Message-ID: <157424.c1035222813@nixpkgs.nixlore.dev>
In-Reply-To: <157424@nixpkgs.nixlore.dev>
References: <157424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157424#issuecomment-1035222813
X-GitHub-Login: boxmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error disappears after updating to Nix 2.4

```console
❯ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"darwin, home-manager, nixpkgs-22.05pre349720.5efc8ca9542"`
 - channels(johannes): `"darwin, home-manager, nixpkgs-22.05pre351617.942b0817e89"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
