From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coreutils: can't build
Date: Sat, 12 Feb 2022 19:09:45 +0000
Message-ID: <158022.c1037402009@nixpkgs.nixlore.dev>
In-Reply-To: <158022@nixpkgs.nixlore.dev>
References: <158022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158022#issuecomment-1037402009
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If 21.05 is no longer supported, I suppose. It seems like everyone was getting coreutils from the nix cache, but that meant anything that relied on a different coreutils would break an install. To be honest, I don't know if 21.11 builds coreutils, either.

Overrides are a part of the nixpkgs featureset, so being able to build an important package locally seems like a real bug until it's confirmed fixed?
