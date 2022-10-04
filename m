From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: init at 1.05.00
Date: Tue, 04 Oct 2022 15:27:16 +0000
Message-ID: <194417.c1267182359@nixpkgs.nixlore.dev>
In-Reply-To: <194417@nixpkgs.nixlore.dev>
References: <194417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194417#issuecomment-1267182359
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is this inside the `ocamlPackages` set? Does the Heptagon compilers behave differently depending on the version of OCaml use to compile them? If not, then please move this package into the main `pkgs` set.
