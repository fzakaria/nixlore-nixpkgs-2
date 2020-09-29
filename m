From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.result: 1.2 -> 1.5
Date: Tue, 29 Sep 2020 05:54:54 +0000
Message-ID: <99042.c700465225@nixpkgs.nixlore.dev>
In-Reply-To: <99042@nixpkgs.nixlore.dev>
References: <99042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99042#issuecomment-700465225
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `result` library is a dependency of hundreds (thousands?) of packages. I suspect that a few of them may break due to the update (like `ocaml-version`; see a proposed fix: #98950). It would be nice to get a list of things that break and then decide on whether to fix them and how.
