From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: init elixir_ls 0.7.0
Date: Sat, 10 Apr 2021 10:40:48 +0000
Message-ID: <118950.c817115557@nixpkgs.nixlore.dev>
In-Reply-To: <118950@nixpkgs.nixlore.dev>
References: <118950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118950#issuecomment-817115557
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn, and here I wanted to be the first one to package something with the new `mixRelease` ^^

The project builds, and runs fine. Tested with NixOS and [LanguageClient-neovim](https://github.com/autozimu/LanguageClient-neovim/). I haven't tested the debugger, since I don't have a VS code installation.

One weird thing is that `nix-review` doesn't detect a change in packages, and so builds nothing. This might have to do with `beamPackages` not being recognized as a "Package Set" ([example](https://search.nixos.org/packages?channel=20.09&from=0&size=50&sort=relevance&query=elixir)).

> Since this is just copying someone else's code, wouldn't it need a copyright notice as required by [the license](https://github.com/hauleth/nix-elixir/blob/master/LICENSE)?

Another possibility would be to ask the original developer for his explicit permission. I also think a mention of its origins in a comment would be nice. I don't think recall having a precedent in nixpkgs where the derivation code mentions its previous license.

Now, I am not a lawyer, but Nixpkgs is also licensed under MIT, with a [copyright to edolstra and Nixpkgs/NixOS contributors](https://github.com/NixOS/nixpkgs/blob/master/COPYING#L1), and it seems @hauleth has contributed to [Nixpkgs](https://github.com/NixOS/nixpkgs/pulls?q=author%3Ahauleth+is%3Amerged), so the Nixpkgs license should be a superset of the one from @hauleth's repository? But I think it's still better to have his explicit permission.
