From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_4_09.ocaml: fix with GCC 12
Date: Sat, 11 Feb 2023 16:02:51 +0000
Message-ID: <215370.c1426808134@nixpkgs.nixlore.dev>
In-Reply-To: <215370@nixpkgs.nixlore.dev>
References: <215370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215370#issuecomment-1426808134
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because in staging-next, GCC 12 is the default, so that's where the failure really becomes noticeable.  But I suppose it would be fine to target master and get the fix in right away.
