From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Wed, 18 Oct 2023 23:46:30 +0000
Message-ID: <212430.c1769588611@nixpkgs.nixlore.dev>
In-Reply-To: <212430@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#issuecomment-1769588611
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks LGTM and https://github.com/NixOS/nixpkgs/pull/245155 makes sense as well. Worth to have in 23.11. I will let the nextcloud maintainer merge but if this helps getting the PR merged, I can try this PR on my nextcloud server.

NB: free format options are often referred to as `settings`. Since we change a lot already, would it make sense to rename `extraOptions` to `settings` as well ?
