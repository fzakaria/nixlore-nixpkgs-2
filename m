From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.re: 1.9.0 -> 1.10.4
Date: Fri, 14 Oct 2022 13:30:07 +0000
Message-ID: <195928.c1279013240@nixpkgs.nixlore.dev>
In-Reply-To: <195928@nixpkgs.nixlore.dev>
References: <195928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195928#issuecomment-1279013240
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a build failure now… Dune 2 is needed to build `re` ≥ 1.10. Question is: do we want to keep 1.9.0 for OCaml < 4.08 or just drop a whole bunch of legacy packages (about two hundreds)?
