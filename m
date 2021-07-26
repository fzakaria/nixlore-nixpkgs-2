From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with getting attributes of path /nix/store/...: No such file or directory
Date: Mon, 26 Jul 2021 19:57:35 +0000
Message-ID: <126141.c886984424@nixpkgs.nixlore.dev>
In-Reply-To: <126141@nixpkgs.nixlore.dev>
References: <126141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126141#issuecomment-886984424
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can also confirm that https://github.com/NixOS/nix/commit/89fba5c8473b8f8b2133698f1e1b9b14535c0bc0 fixed the issue in my `nix-build --store /path` test. Though what I don't understand is why I can't reproduce this issue on the master branch of Nix...
