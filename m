From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove usage of runCommandNoCC aliases
Date: Tue, 07 Jun 2022 17:02:56 +0000
Message-ID: <176723.c1148934588@nixpkgs.nixlore.dev>
In-Reply-To: <176723@nixpkgs.nixlore.dev>
References: <176723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176723#issuecomment-1148934588
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM. What was the original purpose of `runCommandNoCC`

To have a runCommand build with stdenvNoCC so that it does not depend on gcc.

> and why was it aliased to `runCommand`?

The move to aliases.nix was done in https://github.com/NixOS/nixpkgs/pull/134225. runCommandNoCC was originally introduced in https://github.com/NixOS/nixpkgs/commit/97bfc2fac92d90c668ae1ec078356d0bd0a9ddb7 with an alias to runCommand. Back then there was probably no good aliases way to do this.
