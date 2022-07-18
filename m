From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add pbzx and tbd tools on x86_64-darwin
Date: Mon, 18 Jul 2022 11:44:10 +0000
Message-ID: <181550.r1041712738@nixpkgs.nixlore.dev>
In-Reply-To: <181550@nixpkgs.nixlore.dev>
References: <181550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181550#pullrequestreview-1041712738
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this for the SDK bump too so I think it's fine.
Maybe you can at least cherry pick [this commit](https://github.com/NixOS/nixpkgs/commit/61fb0817fc75e519486694123e3b15b4907af8f1) too? It adds `print-reexports` to the bootstrap-tools, which I needed to be able to mix and match SDK and source releases.
That way we can avoid bumping the bootstrap-tools just to add another utility.

As for moving this forward, I think we need to have the bootstrap-tools built by Hydra and then someone from the infra team needs to upload them to be hosted on nixos.org. I don't think the Hydra job I have access to builds the bootstrap-tools tarball though.
