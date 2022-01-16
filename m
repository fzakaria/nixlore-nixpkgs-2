From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan: 1.2.189.1 -> 1.2.198.0
Date: Sun, 16 Jan 2022 16:34:43 +0000
Message-ID: <155163.r853696181@nixpkgs.nixlore.dev>
In-Reply-To: <155163@nixpkgs.nixlore.dev>
References: <155163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155163#pullrequestreview-853696181
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad to finally have some sense in this mess. Can we get this to work with nix-update now? Not sure how that works with packages that need to be upgraded in lockstep, might require a metapackage with an update script that updates all the individual packages?

Diff looks largely good to me but I did not try actually building.
