From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 16 Nov 2023 22:43:53 +0000
Message-ID: <257780.c1815432383@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1815432383
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lizelive 
> one important thing that is missing from nix's blender is https://docs.blender.org/api/current/info_advanced_blender_as_bpy.html

I don't think `bpy` works without Blender.
What specific issue are you having? `bpy` typically isn't used outside of Blender, and even if there's a use case, it's not within scope for this PR. This only implements building multiple versions of blender. It's not a complete refactor, since I don't know enough about nix.

> also pkgs.blender.withPackages is prefered over blender-with-packages

This commit doesn't involve blender-with-packages?

In fact, the move to `blender.withPackages` comes from this PR, but it was separated because it used to introduce a breaking change. It doesn't any more, but this PR is big enough already.
