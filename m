From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add lfs support
Date: Sat, 05 Dec 2020 18:41:41 +0000
Message-ID: <105998.c739332948@nixpkgs.nixlore.dev>
In-Reply-To: <105998@nixpkgs.nixlore.dev>
References: <105998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105998#issuecomment-739332948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using LFS could cause a lot of downloads, not sure if we should advocate for people to also do `meta.hydraPlatforms = [ ];` to prevent hydra from pulling down the world.

If you are using LFS in a public repo you should plan for this.
