From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: shallow clone for submodules
Date: Mon, 25 Sep 2023 20:38:57 +0000
Message-ID: <254172.c1734430004@nixpkgs.nixlore.dev>
In-Reply-To: <254172@nixpkgs.nixlore.dev>
References: <254172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254172#issuecomment-1734430004
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin 
Okay, I think I figured it out.
This should all work now, but I had to change some parts of `make_determinisitic_repo` in `nix-prefetch-git`.
Is there a easy way to check if this breaks other packages?
