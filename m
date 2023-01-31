From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: Allow built-in libraries to clash
Date: Tue, 31 Jan 2023 09:55:42 +0000
Message-ID: <213577.c1410066027@nixpkgs.nixlore.dev>
In-Reply-To: <213577@nixpkgs.nixlore.dev>
References: <213577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213577#issuecomment-1410066027
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we split ocaml compiler instead ? so that it has native stdlib when compiling native binary and cross stdlib to compile cross library ?

I think this is a bigger effort 😅

@symphorien I'm trying to find a way to repro in this repo.

@anmonteiro what would need to be upstreamed here to have good crosscompilation? The OCaml patches + what?
