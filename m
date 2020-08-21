From: "guillaumecherel" <guillaumecherel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git not found when trying to upgrade pubs
Date: Fri, 21 Aug 2020 10:29:20 +0000
Message-ID: <94663.c678200520@nixpkgs.nixlore.dev>
In-Reply-To: <94663@nixpkgs.nixlore.dev>
References: <94663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94663#issuecomment-678200520
X-GitHub-Login: guillaumecherel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your help. I'm going to take the path of disabling git tests as you described.

I would have liked to update the nixpkgs repo with the new version, but this workaround is probably insufficient to make it into the repo, isn't it? I tried diving in the build process with nix-shell to debug but I can only trigger the unpackPhase, I can't figure out how the rest of the build is done. The subsequent phases (configurePhase, buildPhase, …) don't get me anywhere, I guess there is something special about the `buildPythonApplication` function used to make the derivation and I don't know enough about it. Unfortunately I lack time to dive further.

I'm going to raise this issue to the pubs repo in case the developer can do anything about it.
