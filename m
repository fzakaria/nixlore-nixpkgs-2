From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.git: 3.5.0 -> 3.9.1
Date: Mon, 26 Sep 2022 07:23:55 +0000
Message-ID: <188389.c1257591676@nixpkgs.nixlore.dev>
In-Reply-To: <188389@nixpkgs.nixlore.dev>
References: <188389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188389#issuecomment-1257591676
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl I already had a mostly OK `irmin` commit so I did a fixup on that and pushed it here if you want to review again. I tried go through all the `META` files to clean up dependencies as @superherointj suggested to me on Discord.

I removed `irmin-unix` from `wodan-unix` without fixing it since it's already marked as broken.
