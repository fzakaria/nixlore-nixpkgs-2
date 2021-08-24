From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 23:03:08 +0000
Message-ID: <135533.c905032154@nixpkgs.nixlore.dev>
In-Reply-To: <135533@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#issuecomment-905032154
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann 
Then should this function that is already in adapters.nix not be here? There are a few others that I believe are the same as what I'm doing. This is why I thought adapters.nix is exactly the right place for this function. If not, where are you suggesting it go instead? 

Edit: Are you replying to Gytis' https://github.com/NixOS/nixpkgs/pull/135533#discussion_r694717057 comment here? It seems like what you're saying fits that more.
https://github.com/NixOS/nixpkgs/blob/691ab87f0121b87009cf7e52e206a5a5652e5af3/pkgs/stdenv/adapters.nix#L218-L224
