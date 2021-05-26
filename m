From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgsMusl.ocamlPackages.ocaml: Disable pie hardening on musl
Date: Wed, 26 May 2021 15:23:46 +0000
Message-ID: <124498.c848864016@nixpkgs.nixlore.dev>
In-Reply-To: <124498@nixpkgs.nixlore.dev>
References: <124498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124498#issuecomment-848864016
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it seems that this affects all executables that are ocaml build. I fixed a few manually, but is there a way to fix this more widely?
