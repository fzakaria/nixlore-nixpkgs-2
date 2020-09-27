From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.merlin: 3.3.9 -> 3.4.0
Date: Sun, 27 Sep 2020 09:35:09 +0000
Message-ID: <98816.c699611286@nixpkgs.nixlore.dev>
In-Reply-To: <98816@nixpkgs.nixlore.dev>
References: <98816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98816#issuecomment-699611286
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This removes `merlin` for OCaml versions below 4.08. This is quite a regression, isn’t it? It might be better to first fix `csexp` for OCaml < 4.08 and then update `merlin`.
