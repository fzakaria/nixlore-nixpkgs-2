From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{lwt,ocplib-endian}: fix for OCaml >= 5
Date: Wed, 19 Apr 2023 17:04:12 +0000
Message-ID: <227050.c1515077938@nixpkgs.nixlore.dev>
In-Reply-To: <227050@nixpkgs.nixlore.dev>
References: <227050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227050#issuecomment-1515077938
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal in the meantime you can use the OCaml overlays over at https://github.com/nix-ocaml/nix-overlays
@anmonteiro have even started fixing things for OCaml 5.1.

And we provide a cache so that you don't have to build everything.
