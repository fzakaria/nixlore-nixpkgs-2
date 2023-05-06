From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Sat, 06 May 2023 15:41:20 +0000
Message-ID: <111385.c1537167830@nixpkgs.nixlore.dev>
In-Reply-To: <111385@nixpkgs.nixlore.dev>
References: <111385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111385#issuecomment-1537167830
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/pull/226048 I'd like to get rid of NIX_COREFOUNDATION_RPATH for darwin cross, and this PR seems like a better way of achieving that without losing the pure frameworks.

How to proceed? @veprbl would you like to update your PR or want me to pick it up?
