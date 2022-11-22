From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.phylogenetics: run full test suite
Date: Tue, 22 Nov 2022 08:04:38 +0000
Message-ID: <202248.c1323262464@nixpkgs.nixlore.dev>
In-Reply-To: <202248@nixpkgs.nixlore.dev>
References: <202248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202248#issuecomment-1323262464
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running the full test suite sounds a bit costly, isn’t it?

On my laptop it takes about 18-20 seconds to build with the full suite vs 9-10 seconds previously.  Since this is a scientific package and Ocaml packages aren't even built by default on Hydra, I'd say it's acceptable.
