From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Thu, 07 Dec 2023 21:22:29 +0000
Message-ID: <210663.c1846132121@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-1846132121
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could also have a look at [maralorn/nix-output-monitor](https://github.com/maralorn/nix-output-monitor).

`nom` (`nix-output-manager`) is great for most usages of `nixos-rebuild`. However, I find it a bit tedious to remember to append to my long `nixos-rebuild` commands the `|& nom` at the end. I was thinking that perhaps we could have modified the `nixos-rebuild` command to support `nom` as a `nix` alternative? Just like `nixpkgs-review` does - detects whether `nom` is installed and if it does, uses it to display a richer output.

@Profpatsch, as the listed `nixos-rebuild` maintainer, would you accept such a PR? Of course all other involved users are invited to voice their opinion :).
