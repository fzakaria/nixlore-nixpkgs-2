From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Tue, 20 Dec 2022 21:24:18 +0000
Message-ID: <206719.c1360285256@nixpkgs.nixlore.dev>
In-Reply-To: <206719@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#issuecomment-1360285256
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed to use `mkMerge` ([diff](https://github.com/NixOS/nixpkgs/compare/fe86b196691a54de24af78d5c234fd4a19948a93..ff7a7caf4ac723c0b936ce9175ef5952134c6b5c)).

> This seems to break the test currently.

That is weird, the test passes for me locally on all commits (I’m using `nix-build -A kanidm.tests`).
