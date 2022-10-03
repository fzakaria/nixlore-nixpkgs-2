From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 08:52:50 +0000
Message-ID: <122608.rc985531638@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985531638
X-GitHub-Login: utdemir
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

Typo on `trailing`
