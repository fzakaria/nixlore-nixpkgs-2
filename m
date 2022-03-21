From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove unnecessary overrides
Date: Mon, 21 Mar 2022 06:11:22 +0000
Message-ID: <164529.c1073514999@nixpkgs.nixlore.dev>
In-Reply-To: <164529@nixpkgs.nixlore.dev>
References: <164529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164529#issuecomment-1073514999
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ysangkok `nix-shell -p` won't pick up on changes to a local nixpkgs checkout unless told so via `-I`.

Use `nix-build -A <attr path>` from the local repository root instead.

`nixpkgs-review` won't work for testing changes to the 9.2.2 package set anyways.
