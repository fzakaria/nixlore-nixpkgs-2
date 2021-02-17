From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.qtest: 2.11.1 -> 2.11.2
Date: Wed, 17 Feb 2021 16:35:24 +0000
Message-ID: <113395.c780683833@nixpkgs.nixlore.dev>
In-Reply-To: <113395@nixpkgs.nixlore.dev>
References: <113395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113395#issuecomment-780683833
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same mystery uunf error as before from @r-rmcgibbo. I verified manually yesterday that it wasn't an OOM error.

Yep, I suspect it might be a compiler issue specific to OCaml 4.08 (at least I hope it is), but I'll have to verify it first. Then I can mark the package as broken for that compiler version and arch.
