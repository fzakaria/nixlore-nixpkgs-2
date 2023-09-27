From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/flakehub-push: introduce
Date: Wed, 27 Sep 2023 18:45:04 +0000
Message-ID: <257651.c1737908205@nixpkgs.nixlore.dev>
In-Reply-To: <257651@nixpkgs.nixlore.dev>
References: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651#issuecomment-1737908205
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not exactly pubsub, there is already in place a simple mechanism to subscribe to updates in nixpkgs. GitHub publishes RSS/Atom feeds for commit history, so one could query these endpoints today. For example the Atom feed for nixos-unstable: https://github.com/NixOS/nixpkgs/commits/nixos-unstable.atom

With this feed you can pull as frequently or infrequently as you like (or GitHub will allow).

> We seem to support DockerHub in nix-community, so we do have space for something similar, right?

Yes, this is handled in a separate repo in nix-community, not as an action on the main nixpkgs repo.
