From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] camlboot: init unstable-2021-09-08
Date: Mon, 20 Sep 2021 19:56:17 +0000
Message-ID: <138519.c923248580@nixpkgs.nixlore.dev>
In-Reply-To: <138519@nixpkgs.nixlore.dev>
References: <138519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138519#issuecomment-923248580
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     (the generated parser with ocamlyacc is committed and treated as a source file, but is a generated file and thus should not be considered a source).

You mean in camlboot or in the OCaml source?

>     * Replaying the bootstrap chain incrementally could be done, but it is not easy, as I think that unlike Rust, newer versions of OCaml aren't guaranteed to be built with the previous minor version.

That last point is a bummer...
