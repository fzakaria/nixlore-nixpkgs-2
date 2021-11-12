From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages: fix cross compilation for some packages
Date: Fri, 12 Nov 2021 14:28:27 +0000
Message-ID: <145448.c967159140@nixpkgs.nixlore.dev>
In-Reply-To: <145448@nixpkgs.nixlore.dev>
References: <145448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145448#issuecomment-967159140
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How are you testing this?  If I try to build e.g. `pkgsCross.aarch64-multiplatform.ocamlPackages.astring`, it doesn't work because OCaml fails to build.
