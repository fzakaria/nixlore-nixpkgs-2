From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphql-cohttp: `ocaml-crunch` -> `crunch`
Date: Thu, 28 Apr 2022 05:54:30 +0000
Message-ID: <170664.c1111776513@nixpkgs.nixlore.dev>
In-Reply-To: <170664@nixpkgs.nixlore.dev>
References: <170664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170664#issuecomment-1111776513
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ocaml-crunch` does not “bring in” any OCaml compiler. It is a single binary that only depends on glibc (and co.).
