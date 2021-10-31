From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error blocking nixos-unstable
Date: Sun, 31 Oct 2021 13:04:49 +0000
Message-ID: <143937.c955696947@nixpkgs.nixlore.dev>
In-Reply-To: <143937@nixpkgs.nixlore.dev>
References: <143937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143937#issuecomment-955696947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one should suffice:
```bash
hydra-eval-jobs -Inixpkgs=. nixos/release-combined.nix
```
