From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: init at 0.5.1
Date: Mon, 21 Dec 2020 08:08:34 +0000
Message-ID: <107302.r556194486@nixpkgs.nixlore.dev>
In-Reply-To: <107302@nixpkgs.nixlore.dev>
References: <107302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107302#pullrequestreview-556194486
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! :)

Since you are adding yourself as a maintainer, this is typically done in two separate commits:
1. add yourself to the maintainer-list
2. add the package, with yourself as a maintainer

I'm not sure how the plugin automation would work on darwin - there might be issues with purity: https://github.com/LnL7/nix-darwin/issues/112
If you'd like to set it up on NixOS though, that should be possible by modifying `nixos/modules/virtualisation/docker.nix`.
