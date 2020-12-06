From: "rb2k" <rb2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 18:45:43 +0000
Message-ID: <105846.c739545232@nixpkgs.nixlore.dev>
In-Reply-To: <105846@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#issuecomment-739545232
X-GitHub-Login: rb2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 thanks again for the detailed review + suggestions.

I implemented them and updated the other two packages to support the new libplist.

I also finally got around to setting up a nix install on my homeserver.
Just to clarify, I would just have to run ```nixpkgs-review pr 105846``` and wait for a while to see if there's any other packages that are colliding? or is that something that ofbord would already have done as well?
