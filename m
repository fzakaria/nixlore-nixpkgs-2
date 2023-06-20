From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-lib: discard string context for X-Restart-Triggers
Date: Tue, 20 Jun 2023 09:45:31 +0000
Message-ID: <236367.c1598459008@nixpkgs.nixlore.dev>
In-Reply-To: <236367@nixpkgs.nixlore.dev>
References: <236367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236367#issuecomment-1598459008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ➜ nix store diff-closures /nix/var/nix/profiles/system-259-link/ /nix/var/nix/profiles/system-260-link/
> 02overridedns: ε → ∅
> extra-hwdb: ε → ∅
> extra-udev: ε → ∅
> ipv6-privacy-extensions.rules: ε → ∅
> nameservers: ε → ∅

That those oversights don't need to be fixed up by hand.
