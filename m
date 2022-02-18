From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa.drivers: Convert hard links to symlinks
Date: Fri, 18 Feb 2022 18:46:20 +0000
Message-ID: <160267.c1044997844@nixpkgs.nixlore.dev>
In-Reply-To: <160267@nixpkgs.nixlore.dev>
References: <160267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160267#issuecomment-1044997844
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like a better commit message. You mention that NARs don't support hard links. Based on that and the other comments here I assume that results in the files being copied (rather than symlinked) and the motivation of this PR is to reduce the size of the NAR (and Nix store path). Would be nice if you could briefly explain that in 1-2 sentences to help both reviewers (if only to save time) and people who will stumble upon your commit in the future. And please do put the PR description into the commit message. Thanks for including the links to the issues though as well as this improvement :)

@Artturin thanks for extending the wiki. In this case a new section with "Special packages" or "Tricks" (etc.) and a link to the dedicated wiki page for Mesa/OpenGL might make more sense. We also have https://nixos.wiki/wiki/OpenGL#Testing_Mesa_updates there which mentions the `system.replaceRuntimeDependencies` approach that is often required.

> i think we should merge this to master to unblock nixos-unstable

We should also add the channel blocker label to this PR if that's the case (without your comment I wouldn't even be aware of this - should be included in the commit message or at least the PR description too).

Edit: I looked into the referenced issue and https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1039662164 seems like very relevant/important information for the commit message.
