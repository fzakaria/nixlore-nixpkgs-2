From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Mon, 05 Sep 2022 13:36:27 +0000
Message-ID: <189762.c1237043096@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#issuecomment-1237043096
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should only add the pinned 7.4 version if it is required for a package in nixpkgs. So when adding `topologic` to nixpkgs, it would be okay to add the pinned 7.4 version of opencascade.

If we add it, it should be in a `opencascade-occt/7.4.nix` file instead of a separate directory.
