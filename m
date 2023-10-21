From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 21 Oct 2023 15:56:14 +0000
Message-ID: <122608.rc1367751316@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985557777@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985557777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1367751316
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/flatten_references_graph.py
> @@ -0,0 +1,45 @@
> [...]
> +    flatten,
> +    over,
> +    references_graph_to_igraph
> +)
> +
> +from .pipe import pipe
> +
> +MAX_LAYERS = 127

good catch, thanks
