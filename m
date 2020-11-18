From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: removing terraform dependency
Date: Wed, 18 Nov 2020 17:25:58 +0000
Message-ID: <103670.c729830337@nixpkgs.nixlore.dev>
In-Reply-To: <103670@nixpkgs.nixlore.dev>
References: <103670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103670#issuecomment-729830337
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with your frustrations, I patch my terragrunt to use normal terraform and I've seen several posts on here and the Discourse.

For a while I've been trying to set up a `terragrunt.full` option like the `terraform.full` but now that I think about it this is much easier. It makes it a bit less nix-ie but if people want maximum nix we can either put in a `terragrunt.full` or let people patch this wrapper back in.
Thoughts @zimbatm 

---

As a note for future packages or changes you should be targeting `master` rather than `nixos-unstable`.

Although since this is a breaking change for some users this will need to be done carefully and might need to be be merged into `staging-next` instead :thinking:
