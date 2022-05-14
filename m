From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovide failes in mixed glibc configuration
Date: Sat, 14 May 2022 06:10:29 +0000
Message-ID: <168769.c1126650859@nixpkgs.nixlore.dev>
In-Reply-To: <168769@nixpkgs.nixlore.dev>
References: <168769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168769#issuecomment-1126650859
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wondering, if there is a convenient way to use the package source in unstable but evaluate using other channels? The way I'm doing this right now is to copy the file `neovide/default.nix` and `neovide/skia-externals.json` locally, do some modification and import it. This works perfectly but perhaps there is a simpler way?
