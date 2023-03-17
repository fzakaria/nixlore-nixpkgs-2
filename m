From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: fix precedence for or operator
Date: Fri, 17 Mar 2023 13:04:52 +0000
Message-ID: <194222.c1473813583@nixpkgs.nixlore.dev>
In-Reply-To: <194222@nixpkgs.nixlore.dev>
References: <194222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194222#issuecomment-1473813583
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `buildGoPackage` and `buildGoModule` have fixes for the operator precedence, looks like most of the rebuilt packages override `args.buildPhase` to use `make` or whatever the project-specific build system is.
