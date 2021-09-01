From: "rgrinberg" <rgrinberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ocaml lsp improvements
Date: Wed, 01 Sep 2021 19:10:22 +0000
Message-ID: <136152.c910604725@nixpkgs.nixlore.dev>
In-Reply-To: <136152@nixpkgs.nixlore.dev>
References: <136152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136152#issuecomment-910604725
X-GitHub-Login: rgrinberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don’t understand the second commit.

ocaml-lsp 1.7.0 does not support 4.06 as was erroneously stated before. The new version only supports 4.12, as the [opam file](https://github.com/ocaml/ocaml-lsp/blob/master/ocaml-lsp-server.opam#L33) confirms.

> Please double check the contribution guidelines and include the attribute path of the modified package on the first line of the commit message.

Will do.
