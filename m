From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 12:34:44 +0000
Message-ID: <172660.c1124938282@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1124938282
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
❯ NIXPKGS_ALLOW_UNFREE=1 nix path-info --impure --derivation .#legacyPackages.i686-linux.linuxPackages.nvidiaPackages.beta
error: flake output attribute 'legacyPackages.i686-linux.linuxPackages.nvidiaPackages.beta' is not a derivation
```

@NickCao
