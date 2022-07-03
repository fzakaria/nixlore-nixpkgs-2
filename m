From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] WIP: generate vscode extensions
Date: Sun, 03 Jul 2022 18:23:50 +0000
Message-ID: <160978.c1173148998@nixpkgs.nixlore.dev>
In-Reply-To: <160978@nixpkgs.nixlore.dev>
References: <160978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160978#issuecomment-1173148998
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Progress update:

- package list has been hand-copypasted from the current master (73fbb75a9061d4cee01390b40f16eda2bbae1462)
- `overrides.nix` has been added with overrides for all existing packages (I'm not sure if it's done right though, doesn't seem to work on aliases very well so I might need help on finishing that part)
- `update.sh` exists

Notes:

- some of these packages have been updated in the process. I suppose that should go into a separate PR? Perhaps we should start with an almost-empty package list for the input of the generator and append the result of that to the existing package attrset, then migrate the packages to this approach.

Here's what it would like if we only used this for one package initially: https://github.com/kubukoz/nixpkgs/pull/new/vscode-extensions-generated-init
