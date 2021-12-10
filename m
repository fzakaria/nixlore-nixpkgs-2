From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: define used hook variables
Date: Fri, 10 Dec 2021 21:50:02 +0000
Message-ID: <150080.c991321369@nixpkgs.nixlore.dev>
In-Reply-To: <150080@nixpkgs.nixlore.dev>
References: <150080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150080#issuecomment-991321369
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the problem here is that we use `-u` to not allowed undefined variables, but bash has a special syntax to allow deferencing of undefined variables anyways. To give a chance to other shells, I'm adding a definition for those variables. It's a little more verbose, but hopefully it's one step in the direction of making things clearer.
