From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disfetch: 1.18 -> 1.20
Date: Sat, 20 Mar 2021 16:40:03 +0000
Message-ID: <115086.c803401481@nixpkgs.nixlore.dev>
In-Reply-To: <115086@nixpkgs.nixlore.dev>
References: <115086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115086#issuecomment-803401481
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing, it will appear in the unstable channels all by itself. [Hydra](https://hydra.nixos.org) builds the packages required for a particular channel and updates the channel, if the builds succeed. This way we can use pre-built and tested packages.

On [status.nixos.org](https://status.nixos.org) you can watch the channels advance. `nixos-unstable` for example advanced 8 hours ago and is already on a commit after this PR. So if you update channels on your system, you should be able to use disfetch 1.20.
