From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flake check mentions cabal2nix in its error message
Date: Thu, 09 Feb 2023 15:08:08 +0000
Message-ID: <181855.c1424341091@nixpkgs.nixlore.dev>
In-Reply-To: <181855@nixpkgs.nixlore.dev>
References: <181855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181855#issuecomment-1424341091
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix flake check` evaluates all attributes of a flake

> Yet another simple solution would be to only add attributes for x86_64 to flake in the first place.

Is it possible to tell `nix flake check` to only check these attributes? I tried `nix flake check --system x86_64-linux` and `nix flake check --arg system x86_64-linux`, but that didn't work.
