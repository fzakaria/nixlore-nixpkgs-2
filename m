From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 27 Oct 2023 10:31:57 +0000
Message-ID: <257780.c1782682207@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1782682207
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Squashed commits, addressed changes from @SomeoneSerge. 

@SuperSandro2000 I've implemented many changes requested, but I'm confused with some parts, and I left some comments for you.

@Madouura I have no idea with splicing is. It seems related to how `blender-with-packages` is implemented. With this PR,  `blender-with-packages` would be moved as an alias, and would be pointed at `blenderVersions.stable.withPackages` instead.

I've only done the bare minimum to make `wrapper.nix` (where withPackages is defined) support my package implementation. Any problems specifically with the implementation of `wrapper.nix` is out of scope for this PR, since I didn't make it, it isn't exactly part of my original goals, and I don't know how to fix it (yet).

I guess feel free to make an issue or PR?
