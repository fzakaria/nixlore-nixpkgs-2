From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdt: init at 1.3.3
Date: Sun, 23 Aug 2020 00:32:27 +0000
Message-ID: <96038.rc475152953@nixpkgs.nixlore.dev>
In-Reply-To: <96038.rc475149568@nixpkgs.nixlore.dev>
References: <96038@nixpkgs.nixlore.dev> <96038.rc475149568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96038#discussion_r475152953
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/hdt/default.nix b/pkgs/misc/hdt/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  patchPhase = "patchShebangs ./autogen.sh";
> +
> +  preConfigurePhases = "./autogen.sh";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://www.rdfhdt.org/";
> +    description = "Header Dictionary Triples (HDT) is a compression format for RDF data that can also be queried for Triple Patterns.";
> +    license = stdenv.lib.licenses.lgpl21;

Made change
