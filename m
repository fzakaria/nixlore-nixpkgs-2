From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: why Sandboxing is not working on your platform nixos,and it doesn't matter,right ?
Date: Tue, 01 Mar 2022 16:23:21 +0000
Message-ID: <162377.c1055619640@nixpkgs.nixlore.dev>
In-Reply-To: <162377@nixpkgs.nixlore.dev>
References: <162377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162377#issuecomment-1055619640
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was crossposted as https://github.com/ocaml/opam/issues/5077, which has more information.
Running OCaml in a FHS is not officially supported on NixOS, so when building the FHS you have to take care of dependencies yourself, especially Bubblewrap.
In general, please see the Manual about OCaml in Nix:
https://nixos.org/manual/nixpkgs/stable/#sec-language-ocaml

This thread in Discourse also has a link to a Telegram group, if you need more support: https://discourse.nixos.org/t/ocaml-builddunepackage-not-working-in-21-05/13700/5
