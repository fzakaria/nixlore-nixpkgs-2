From: "matthiasdv" <matthiasdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Wed, 08 Dec 2021 21:13:15 +0000
Message-ID: <149715.c989200309@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#issuecomment-989200309
X-GitHub-Login: matthiasdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for your comprehensive answer on https://github.com/NixOS/nixpkgs/pull/108224#issuecomment-987344932.

The upstream PR has been merged :confetti_ball: (https://github.com/jellyfin/jellyfin/pull/6953)

I am an absolute novice to nix and nixOS and have some beginner questions: 

- How do I test these changes locally? Is there a way to instruct nix(OS) to use a local nixpkgs repo instead of the published one? I'm currently defining a new service in my config which is a copied version of the nixpkgs one. But this causes namespace conflicts. 
- I'm assuming we need to wait until those upstream changes get released in an actual release so we can version bump? 
- I'm struggling with the config syntax a bit... Is there something for nix akin to the PIL for Lua? 


Thanks in advance!
