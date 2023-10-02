From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/flake: set up NIX_PATH and system flake registry automatically
Date: Mon, 02 Oct 2023 21:43:28 +0000
Message-ID: <254405.c1743812055@nixpkgs.nixlore.dev>
In-Reply-To: <254405@nixpkgs.nixlore.dev>
References: <254405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254405#issuecomment-1743812055
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I have pushed a change rewriting the documentation to have examples and to use more clear wording. I have also turned it on by default.

The reasoning for enabling it by default on flake configurations is that we do things that are suboptimal for closure size by default, for example `environment.noXlibs = false;`, `documentation.enable = true;`, and it seems much more important to make the out of the box experience better for machines that might be used interactively.

This change only affects systems built with flakes.
