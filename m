From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: fix Python bindings
Date: Tue, 08 Aug 2023 16:07:23 +0000
Message-ID: <247435.c1669902863@nixpkgs.nixlore.dev>
In-Reply-To: <247435@nixpkgs.nixlore.dev>
References: <247435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247435#issuecomment-1669902863
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
environment.systemPackages = with pkgs; [ python3Packages.libgpiod ]
```
when I run a python3 shell, I cannot import `gpiod` so this still isn't fixed @lopsided98.
