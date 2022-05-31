From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rmfuse: don't use poetry2nix
Date: Tue, 31 May 2022 12:08:38 +0000
Message-ID: <175552.c1142049214@nixpkgs.nixlore.dev>
In-Reply-To: <175552@nixpkgs.nixlore.dev>
References: <175552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175552#issuecomment-1142049214
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using poetry2nix is insecure: https://github.com/NixOS/nixpkgs/pull/175600
And manually updating the lockfile is not an option because the package maintainer would have to constantly look out for vulnerabilities in *all* dependencies.
We as a distro have a responsibility to keep stuff up to date and secure. There's no way to live up to that promise using poetry2nix.
