From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral-gui: 1.2.1 -> 1.2.2
Date: Thu, 03 Dec 2020 16:18:12 +0000
Message-ID: <103327.c738113265@nixpkgs.nixlore.dev>
In-Reply-To: <103327@nixpkgs.nixlore.dev>
References: <103327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103327#issuecomment-738113265
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What still needs to happen for this to get merged? Rebased it and it now also correctly builds for python39.

```
maestral (1.2.1 → 1.2.2) maestral-qt (1.2.1 → 1.2.2) python3.7-maestral (1.2.1 → 1.2.2) python3.8-maestral (1.2.1 → 1.2.2) python3.9-maestral (1.2.1 → 1.2.2)

warning: unknown setting 'experimental-features'
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/frijters/.cache/nixpkgs-review/rev-f01c236e9bc1dd0126780c449405dda0d02c68f8/build.nix
warning: unknown setting 'experimental-features'
[3 built, 145 copied (237.4 MiB), 41.6 MiB DL]
4 package built:
maestral maestral-gui python37Packages.maestral python39Packages.maestral
```
