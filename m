From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.7.1 -> 2.7.2
Date: Mon, 28 Aug 2023 08:44:45 +0000
Message-ID: <251872.c1695288262@nixpkgs.nixlore.dev>
In-Reply-To: <251872@nixpkgs.nixlore.dev>
References: <251872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251872#issuecomment-1695288262
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible the generated binary is large enough that it's failing to link?

It’s easily possible to run out of ram, but if there’s enough ram, linking shouldn’t fail.
A problem that we have been seeing is that derivations become too big to be stored on cache.nixos.org, but that doesn’t hinder local build.

> Is there a flag I can set in nixpkgs.config to reduce the number of GPU targets to build for?

There are flags for individual packages, but I’m not aware of a global flag.

I’m not that familiar with all the ROCm libraries, so take my answers with a grain of salt.
