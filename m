From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: fix missing quotes for admin password
Date: Sat, 29 Oct 2022 11:23:41 +0000
Message-ID: <195142.c1295807968@nixpkgs.nixlore.dev>
In-Reply-To: <195142@nixpkgs.nixlore.dev>
References: <195142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195142#issuecomment-1295807968
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would absolutely prefer to go with the solution suggested by @alyssais. Here is my complete solution to the python double escaping problem: https://github.com/talyz/nixpkgs/commit/afa8533be32517b0d476f2ebea58af9e7bf79b57, i.e. read from a file instead of splicing in the actual password.
