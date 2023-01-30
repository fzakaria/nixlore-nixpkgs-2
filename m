From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: Allow built-in libraries to clash
Date: Mon, 30 Jan 2023 19:18:55 +0000
Message-ID: <213577.c1409203468@nixpkgs.nixlore.dev>
In-Reply-To: <213577@nixpkgs.nixlore.dev>
References: <213577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213577#issuecomment-1409203468
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien i think that's because you only have the musl compiler. We saw it in our OCaml overlays when compiling to arm64.
