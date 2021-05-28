From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: replace createFindlibDestdir with equivalent preInstall hook
Date: Fri, 28 May 2021 14:18:57 +0000
Message-ID: <124504.c850452278@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504#issuecomment-850452278
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am waiting for a nixpkgs-review to fully run currently and I want to add the removal of `createFindlibDestdir` to the release notes for 21.11. Also I'm thinking about merging some of the unrelated refactors in a separate PR (everything relating to phase hooks, package removals, …), unfortunately the changed areas are the same in both cases, so the changes kinda depend on each other (at least if you don't want to spend your time manually merging).
