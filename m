From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aerc: fix version number and wrap gnupg
Date: Wed, 25 Oct 2023 18:43:51 +0000
Message-ID: <259861.r1698038834@nixpkgs.nixlore.dev>
In-Reply-To: <259861@nixpkgs.nixlore.dev>
References: <259861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259861#pullrequestreview-1698038834
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

> I also changed aerc such that gnupg is also wrapped because while aerc can be configured to use an external gpg implementation you can not configure which gpg to use and aerc just uses the one on the path. I don't really know whether it's better to not use that wrapper, I'd be happy to drop that commit again in that case.

If it's common for users to want to supply a different gpg, you could add an option to specify the gpg package. It feels to me more "nix-like" to be explicit about dependencies and allow different dependencies to coexist on a single system.

Reviewed-by: Majiir <Majiir@users.noreply.github.com>
