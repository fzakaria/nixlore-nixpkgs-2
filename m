From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Fri, 29 Nov 2024 22:08:03 +0000
Message-ID: <122608.rc1863959574@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc1855217891@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc1855217891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1863959574
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py b/pkgs/by-name/fl/flattenReferencesGraph/src/flatten_references_graph/lib.py
> @@ -0,0 +1,329 @@
> [...]
> +    return tlz.mapcat(
> +        lambda vertex: graph.subcomponent(vertex, mode=mode),
> +        vertices
> +    )
> +
> +
> +@curry
> +def egdes_for_reference_graph_node(path_to_size_dict, reference_graph_node):

fixed in 88bdfb156538, thanks!
