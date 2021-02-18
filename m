From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: Run git-init with --initial-branch=master
Date: Thu, 18 Feb 2021 02:24:06 +0000
Message-ID: <113313.c780996327@nixpkgs.nixlore.dev>
In-Reply-To: <113313@nixpkgs.nixlore.dev>
References: <113313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113313#issuecomment-780996327
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought about that too but given that Git will AFAIK switch to main as new default and using master is now controversial it seemed better to switch to main right away (before anyone complains that we're explicitly using master).

Which will probably be overwritten back to master if it can cause issues. This PR is about hiding a message we don't need to see everytime not changing the defaults of tooling in nixpkgs which could break a lot of things and I just don't want to risk that.

> Anyway, I don't care about master vs. main [0] but I'd like to have a quick vote (not sure if that'll work but I don't have a better idea :o) on this so that we can hopefully reach some rough consensus.

> Could those in favor of main react to this issue with 👍 and those in favor of master react with 👎?

No, this is not about politics or opinion. This is about if it breaks anything around the nix tooling. If it does break anything than we keep master to not break anything. If it does not matter then it is whatever and the default branch could even be homeless-shelter.

If you are just hiding the message and don't change anything I feel comfortable to merge this without breaking anything or causing regressions. If you change the default branch I don't feel comfortable to merge it.
