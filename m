From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slurm: init at 0.4.4
Date: Tue, 26 Sep 2023 00:57:08 +0000
Message-ID: <257357.c1734672237@nixpkgs.nixlore.dev>
In-Reply-To: <257357@nixpkgs.nixlore.dev>
References: <257357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257357#issuecomment-1734672237
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are missing the "include" of the new package in `pkgs/top-level/all-packages.nix` like:
```
  slurm-cli = callPackage ../tools/networking/slurm-cli { };
```
