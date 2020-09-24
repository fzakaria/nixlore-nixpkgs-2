From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dot-merlin-reader: init at 3.4.0
Date: Thu, 24 Sep 2020 12:56:55 +0000
Message-ID: <98603.c698326523@nixpkgs.nixlore.dev>
In-Reply-To: <98603@nixpkgs.nixlore.dev>
References: <98603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98603#issuecomment-698326523
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl that's a good point, I don't think the OCaml version matters. AFAICT the sole responsibility of `dot-merlin-reader` is to read `.merlin` files.

The only requirement is that the version of `dot-merlin-reader` has to match `merlin`: https://opam.ocaml.org/packages/merlin/merlin.3.4.0/
