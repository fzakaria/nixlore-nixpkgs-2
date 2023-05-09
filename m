From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] in-formant: 2021-06-30 -> unstable-2022-09-15; unbreak
Date: Tue, 09 May 2023 14:33:16 +0000
Message-ID: <220421.c1540247660@nixpkgs.nixlore.dev>
In-Reply-To: <220421@nixpkgs.nixlore.dev>
References: <220421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220421#issuecomment-1540247660
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220421` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)
```
[nix-shell:~/.cache/nixpkgs-review/pr-220421-2]$ nix-build ./nixpkgs --system aarch64-linux -A in-formant
error: libtorch is not available for this platform
(use '--show-trace' to show detailed location information)
```
Result of `nixpkgs-review pr 220421` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- in-formant
