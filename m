From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging] python3Packages.sphinx: fails to build on staging
Date: Tue, 07 Dec 2021 15:19:30 +0000
Message-ID: <147547.c988024051@nixpkgs.nixlore.dev>
In-Reply-To: <147547@nixpkgs.nixlore.dev>
References: <147547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147547#issuecomment-988024051
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not really a solution for all the people who're running a macOS install that has been upgraded a couple times from when HFS+ was still the default though.

I think modifying the source with extraPostFetch and patching everything that depends on the file names is the most thorough solution.

Looks like it's [not a problem on staging-next anymore though](https://hydra.nixos.org/build/160483601), can't reproduce it locally either.
