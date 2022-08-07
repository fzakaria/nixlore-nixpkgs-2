From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] arrow-cpp: 8.0.0 -> 9.0.0
Date: Sun, 07 Aug 2022 20:17:27 +0000
Message-ID: <185124.c1207478193@nixpkgs.nixlore.dev>
In-Reply-To: <185124@nixpkgs.nixlore.dev>
References: <185124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185124#issuecomment-1207478193
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yup, this is a flaw in `nixpkgs-review` - the "skip package" mechanism won't stop it attempting to build packages that _depend on_ the package in question, of course causing it to be built.

We would need to work with overlays in nixpkgs-review to achieve that. PRs are welcome.
