From: "nviets" <nviets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: add cran mirrors
Date: Tue, 28 Mar 2023 02:25:38 +0000
Message-ID: <222993.c1486113870@nixpkgs.nixlore.dev>
In-Reply-To: <222993@nixpkgs.nixlore.dev>
References: <222993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222993#issuecomment-1486113870
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this?

On a related note, I generally build R in an air gapped environment and need to overlay all of this with my own artifactory mirrors. I also add my own private mirrors for internal packages.

The situation is pretty standard for enterprise, and I wonder if we could make mirrors.nix in fetchurl and default.nix more extensible.

Are you open to doing something like that with r-modules?
