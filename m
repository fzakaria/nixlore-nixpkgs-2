From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beam modules throw `bus error` in aarch64-darwin on macOS 14 Sonoma
Date: Tue, 17 Oct 2023 12:16:33 +0000
Message-ID: <258100.c1766298333@nixpkgs.nixlore.dev>
In-Reply-To: <258100@nixpkgs.nixlore.dev>
References: <258100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258100#issuecomment-1766298333
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, then it should be good.

> A comment
> 
> `nix-shell` and `nix shell` are using different mechanism for searching nix expressions:
> + `nix-shell` is using NIX_PATH, which is configured by `nix.nixPath`.
> + `nix shell` is using Flake Registry, which is configured by `nix.registry`.
> 
> You can try fine-tuning the NIX_PATH, and it should work as well.
