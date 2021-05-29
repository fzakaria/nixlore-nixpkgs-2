From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.ocamlPackages.ocaml: -r and -pie may not be used together
Date: Sat, 29 May 2021 12:33:04 +0000
Message-ID: <124476.c850825473@nixpkgs.nixlore.dev>
In-Reply-To: <124476@nixpkgs.nixlore.dev>
References: <124476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124476#issuecomment-850825473
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lld with gcc is currently not supported and I think last time I tried we can't build OCaml and all its dependencies with clang+lld fully yet…
