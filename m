From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Planka
Date: Sun, 29 Sep 2024 12:42:37 +0000
Message-ID: <238500.c2381342900@nixpkgs.nixlore.dev>
In-Reply-To: <238500@nixpkgs.nixlore.dev>
References: <238500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238500#issuecomment-2381342900
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JustAlternate I set it up and it's working. Thanks for sharing. It just sucks because upstream hasn't added configurations for lots of stuff, so you kind of end up _needing_ to patch it to customize hardly anything about your deployment. Nix is much better at this than docker, as with docker you have to do a imperative rebuild process & manually point the deployment entypoint at the new image, but with Nix a custom package can just be built from another upstream package on the fly.

(I also like using Nix for other reasons, e.g. true reproducibility, etc).
