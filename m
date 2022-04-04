From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:50:33 +0000
Message-ID: <167016.c1087179618@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087179618
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could add a release-cuda.nix in pkgs/top-level that is buildable by a Hydra.

Ah nice, although I'm not sure that Hydra will build these packages as they are marked unfree? I understand that that is an issue with the current/legacy cudatoolkit.
