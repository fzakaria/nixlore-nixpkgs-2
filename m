From: "leoluk" <leoluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/netmeta: init
Date: Tue, 12 Dec 2023 18:34:30 +0000
Message-ID: <232490.c1852597748@nixpkgs.nixlore.dev>
In-Reply-To: <232490@nixpkgs.nixlore.dev>
References: <232490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232490#issuecomment-1852597748
X-GitHub-Login: leoluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NetMeta team (mostly @fionera and I) is going to migrate NetMeta to Nix shortly, with pure-Nix dependencies and clean separation of concerns w.r.t. the Cue config for better control over security updates and supply chain. Our pinned nixpkgs version would track current nixpkgs stable and we would ideally be able to update dependencies in lockstep.

We would kindly request for this PR not be merged in the current state, or it be renamed to something like `netmeta-lite`, to avoid unnecessary work and migrations. We are already receiving support requests by people using this draft PR in production.

No opposition at all to an in-tree module, but we'd much rather spend extra effort to do it cleanly.

We appreciate all the work here and are looking forward to collaborate with Wobcom on this!
