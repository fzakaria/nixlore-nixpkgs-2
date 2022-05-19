From: "PlumpMath" <PlumpMath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] nbb: init at 0.5.103
Date: Thu, 19 May 2022 20:34:38 +0000
Message-ID: <173452.r979233024@nixpkgs.nixlore.dev>
In-Reply-To: <173452@nixpkgs.nixlore.dev>
References: <173452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173452#pullrequestreview-979233024
X-GitHub-Login: PlumpMath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

conversations reviews.
hmm 
https://github.com/NixOS/nixpkgs/search?q=NODE_PATH

I don't know how to load the installed nodePackages if I use something in particular. If you install nix as a user (including node2nix), everything is gathered under ~/.nix-profile/lib/node_modules.

Anyway, I’ll use NODE_PATH and overrideAttr after uploaded this pull request.
