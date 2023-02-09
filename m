From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Thu, 09 Feb 2023 23:59:24 +0000
Message-ID: <215400.r1292202916@nixpkgs.nixlore.dev>
In-Reply-To: <215400@nixpkgs.nixlore.dev>
References: <215400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215400#pullrequestreview-1292202916
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for contributing! I'll help you get this PR into a mergeable state. 
First, for your change to have any effect, you'd have to add your package to ``pkgs/top-level/all-packages.nix``. 
You'll also need to add yourself as a maintainer is the ``maintainers/maintainers-list.nix`` file.
Finally, the PR commits will need to be organized exactly like this: 
 1) ``maintainers: add benwis``
2) ``cargo-leptos: init at 0.1.7``
You'll need to rebase your branch for that :)
