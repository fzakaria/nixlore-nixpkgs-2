From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppxlib: add ppxlib 0.20.0
Date: Sat, 26 Dec 2020 14:44:02 +0000
Message-ID: <107248.c751362765@nixpkgs.nixlore.dev>
In-Reply-To: <107248@nixpkgs.nixlore.dev>
References: <107248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107248#issuecomment-751362765
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my testing updating ppxlib to 0.16.0 doesn't even work, the problem is the differing versions of ocaml-migrate-parsetree being propagated in that case. Updating ocaml-migrate-parsetree to 2.1.0 doesn't seem feasible at the moment as well.

I'm not sure how to proceed here, maybe we just have to wait for wider adoption of ocaml-migrate-parsetree 2.1.0.
