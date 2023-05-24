From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica 13.2 fails to start
Date: Wed, 24 May 2023 00:17:48 +0000
Message-ID: <211117.c1560283860@nixpkgs.nixlore.dev>
In-Reply-To: <211117@nixpkgs.nixlore.dev>
References: <211117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211117#issuecomment-1560283860
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fundamental problem is that Nix store paths are hardcoded into Mathematica's config files at runtime, right? So it would seem that the FHS env is not a hack, but the right approach here to make this proprietary piece of software work. Can confirm the `--clean`/`--cleanStart` workaround works if you're not overly attached to your preferences.

Right, that is a possible reason. I have just finished a vital course last Friday, so I will have time to test the FHS solution in the following days.
