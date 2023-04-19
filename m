From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocaml-ng.ocamlPackages_5_0.mdx
Date: Wed, 19 Apr 2023 11:42:59 +0000
Message-ID: <227024.c1514586154@nixpkgs.nixlore.dev>
In-Reply-To: <227024@nixpkgs.nixlore.dev>
References: <227024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227024#issuecomment-1514586154
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both `ocplib-endian` and `lwt` need patches to remove `bigarray` from dune files.
