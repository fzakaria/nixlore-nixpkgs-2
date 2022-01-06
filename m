From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Thu, 06 Jan 2022 12:06:56 +0000
Message-ID: <119132.c1006529293@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1006529293
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minijackson Thanks for the feedback! If you want I can also push to your branch and continue this PR, so discussion history doesn't get lost.

I chose to remove the `package` option, as it is usually only added for packages where an alternative exists *in Nixpkgs*. For every other modification overlays are much better suited imo, as you don't have to watch for mixing `cfg.package` and `pkgs.mobilizon` in the module.
