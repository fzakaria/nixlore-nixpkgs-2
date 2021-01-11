From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add lfs support
Date: Mon, 11 Jan 2021 17:38:03 +0000
Message-ID: <105998.c758109246@nixpkgs.nixlore.dev>
In-Reply-To: <105998@nixpkgs.nixlore.dev>
References: <105998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105998#issuecomment-758109246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran `nix-build --check <pkg>.src` on a dozen or so packages which use fetchgit with or without `fetchSubmodules`, and they all are able to be reproduced.
