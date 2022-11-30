From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reproducibility of Haskell Stack development is broken on NixOS
Date: Wed, 30 Nov 2022 05:00:07 +0000
Message-ID: <203602.c1331645209@nixpkgs.nixlore.dev>
In-Reply-To: <203602@nixpkgs.nixlore.dev>
References: <203602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203602#issuecomment-1331645209
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that it is really a Nixpkgs problem that Stack isn't fully reproducible out-of-the-box (without pinning anything).  There are lots of examples of other CLI tools that Nixpkgs provides that aren't fully reproducible, and it is generally not considered a Nixpkgs problem.  (I guess Stack is a little unique, since it _does_ have Nix integration, unlike a lot of other tools.)

I'm going to go ahead and close this, but if you feel strongly about this, maybe you could create an issue on the upstream Stack repo?  Or you could try to argue why the way Stack works by default is actually a Nixpkgs problem (and not a Stack problem).
