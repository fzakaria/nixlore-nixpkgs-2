From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/tools: switch to fetchFromGitHub part 2
Date: Sun, 19 Sep 2021 22:13:35 +0000
Message-ID: <138573.c922545121@nixpkgs.nixlore.dev>
In-Reply-To: <138573@nixpkgs.nixlore.dev>
References: <138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138573#issuecomment-922545121
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sha256` is already deprecated and replaced by `hash`.
i wrote an shell-script to automatically recalculate the hashes.

i perfectly understand why you want the `sha256`.
On the other hand i am not feeling well by being slowed down by software that it is not dependent on. Ideally the software should be updated. if i see it correctly `nix-update` supports it already: [structure](https://github.com/Mic92/nix-update/blob/b167cc623191bc8bb1afbc7f3ab5ac0a039f70dd/nix_update/eval.py#L28), [calculating hashes](https://github.com/Mic92/nix-update/blob/b167cc623191bc8bb1afbc7f3ab5ac0a039f70dd/nix_update/update.py#L54)
