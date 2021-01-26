From: "kit-ty-kate" <kit-ty-kate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.7 -> 1.7.8
Date: Tue, 26 Jan 2021 16:31:32 +0000
Message-ID: <110374.c767664287@nixpkgs.nixlore.dev>
In-Reply-To: <110374@nixpkgs.nixlore.dev>
References: <110374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110374#issuecomment-767664287
X-GitHub-Login: kit-ty-kate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option the opam-repository took is to simply patch 1.7.7: https://github.com/ocaml/opam-repository/pull/18041.
I'm not sure how NixOS deals with conflicts but since extlib and extlib-compat are incompatible it was not the right solution for us.

Furthermore the compat version adds more incompatible modules than previous version of extlib so I would suggest not to use it in NixOS.
