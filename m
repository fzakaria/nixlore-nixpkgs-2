From: "Kirens" <Kirens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua: change phase of luarocks-move-data hook
Date: Wed, 30 Nov 2022 13:23:12 +0000
Message-ID: <203666.c1332148186@nixpkgs.nixlore.dev>
In-Reply-To: <203666@nixpkgs.nixlore.dev>
References: <203666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203666#issuecomment-1332148186
X-GitHub-Login: Kirens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to happen to any package created with `buildNeovimPluginFrom2Nix` that contains documentation. In essence, there are:
* gitsigns-nvim
* lush-nvim

A test should not have to be too convoluted, I can give it a go.
