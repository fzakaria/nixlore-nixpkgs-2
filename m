From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 25 Oct 2023 06:52:55 +0000
Message-ID: <122608.rc1371239550@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985531638@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985531638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1371239550
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py
> @@ -0,0 +1,48 @@
> [...]
> +    debug("result", result)
> +
> +    return json.dumps(
> +        result,
> +        # For reproducibility.
> +        sort_keys=True,
> +        indent=2,
> +        # Avoid training whitespaces.

fixed in 1ad45b43221a38594b86f25b8a1add7bed5ade76
