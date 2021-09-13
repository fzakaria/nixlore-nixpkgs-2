From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocm: add update scripts
Date: Mon, 13 Sep 2021 08:50:32 +0000
Message-ID: <137117.c917976871@nixpkgs.nixlore.dev>
In-Reply-To: <137117@nixpkgs.nixlore.dev>
References: <137117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137117#issuecomment-917976871
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn’t know nix-update before. Seems like it needs a regex (like `nix-update rocm-smi --version-regex 'rocm-(.*)'`), it can’t update llvm and for some reason it also cannot update hip (`Nix's builtins.parseDrvName could not parse the version from hip`).

Using the update.nix script for all packages looks more convenient to me.
