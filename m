From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: enable tests, reformat
Date: Sat, 12 Feb 2022 08:20:37 +0000
Message-ID: <157584.c1037060879@nixpkgs.nixlore.dev>
In-Reply-To: <157584@nixpkgs.nixlore.dev>
References: <157584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157584#issuecomment-1037060879
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail on `x86_64-darwin`, ~and that's blocking `nixpkgs-unstable`~: https://hydra.nixos.org/build/166547282

So... at least `doCheck = false;` based on platform?
