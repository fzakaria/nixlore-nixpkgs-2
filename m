From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox won't let me install add-ons. Now what?
Date: Mon, 07 Dec 2020 16:36:57 +0000
Message-ID: <105987.c740032497@nixpkgs.nixlore.dev>
In-Reply-To: <105987@nixpkgs.nixlore.dev>
References: <105987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105987#issuecomment-740032497
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, forcing the installation of add-ons to go through Nix-level configuration is not, and while still controversial, way less out of character for what is often done in Nixpkgs.

Personally, when I use a piece of software on my machine, I evaluate whether I need Nix to configure it or not, by considering how many paths to the Nix store does the configuration need. That's why (I might be a minority in the community) most of my configs (Vim's configs included) are not managed via home-manager and such because they don't require anything that can't leave outside the store forever - no compiled files are needed.

The Vim and Neovim wrappers don't do the equivalent of deleting your existing configs. People here are upset I think because their browser configuration is "imperative" and they never felt like Nix configuration level is what's missing to them in this space - probably because it doesn't involve compiling files (only putting a few javascript files in the right place). Also, it updates by itself thanks to Mozilla's infrastructure - probably better and faster then we will ever succeed, considering the delay of channel updating etc.

I'm not saying that the whole change is not useful for some users, but for most of us it's not.
