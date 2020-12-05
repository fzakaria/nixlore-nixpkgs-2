From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add lfs support
Date: Sat, 05 Dec 2020 19:10:06 +0000
Message-ID: <105998.c739336189@nixpkgs.nixlore.dev>
In-Reply-To: <105998@nixpkgs.nixlore.dev>
References: <105998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105998#issuecomment-739336189
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are using LFS in a public repo you should plan for this.

Yes, but exposing lfs within nixpkgs may encourage people to use it for packaging other projects (which is fine). Just don't want to bloat the nix cache with all of these large src pulls
