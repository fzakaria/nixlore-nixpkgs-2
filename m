From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciidoctor-with-extensions: add Java dependency
Date: Tue, 09 Aug 2022 18:17:49 +0000
Message-ID: <185816.c1209717500@nixpkgs.nixlore.dev>
In-Reply-To: <185816@nixpkgs.nixlore.dev>
References: <185816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185816#issuecomment-1209717500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting you from the discourse thread:

> The asciidoctor-with-extensions package already [includes](https://github.com/NixOS/nixpkgs/blob/92fe622fdfe477a85662bb77678e39fa70373f13/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix#L54-L74) ditaa because it’s [bundled](https://github.com/asciidoctor/asciidoctor-diagram/tree/982345d4bed4aaff150d49aa2d69d7741403d695/deps/ditaa/lib/asciidoctor-diagram/ditaa) with the asciidoctor-diagram-ditaamini gem

Do we know which gem among those that appear in [asciidoctor-with-extensions/Gemfile](https://github.com/NixOS/nixpkgs/blob/0c60eb310e22e4b637a4de750ca51bf4118e75c8/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile) pull the asciidoctor-diagram-ditaamini ? It'd be nice to document that in a comment somehow. Other then that, the change looks good, though perhaps I'd default the `withJava` to `false`.
