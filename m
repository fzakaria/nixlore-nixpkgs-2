From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.0.28 -> 6.0.29
Date: Sun, 07 Feb 2021 12:11:27 +0000
Message-ID: <112294.c774664205@nixpkgs.nixlore.dev>
In-Reply-To: <112294@nixpkgs.nixlore.dev>
References: <112294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112294#issuecomment-774664205
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112294` at 0d0aeb8e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- metasploit <https://gist.github.com/a0dc04f65d38462d537131ada69e28a9>

  1 warning produced:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/metasploit/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
