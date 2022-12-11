From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: validate config at build time
Date: Sun, 11 Dec 2022 13:23:21 +0000
Message-ID: <205561.c1345553757@nixpkgs.nixlore.dev>
In-Reply-To: <205561@nixpkgs.nixlore.dev>
References: <205561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205561#issuecomment-1345553757
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This runs gixy, which is a linter for some specific kinds of semantic issues, but not syntax errors. Note that this change caught a (deliberate) syntax error in the nginx nixos test that was not caught by gixy.
