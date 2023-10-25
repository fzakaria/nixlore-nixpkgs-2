From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Wed, 25 Oct 2023 07:11:49 +0000
Message-ID: <122608.rc1371257806@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc985566144@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc985566144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r1371257806
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/split_paths.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/split_paths.py
> @@ -0,0 +1,226 @@
> [...]
> +
> +
> +@curry
> +def add_root(added_root_name, graph):
> +    """Add single root to the graph connected to all existing roots.
> +
> +    If graph has only one root, return the graph unchanged and the name
> +    of the root vertex.

addressed in 29836710e3c22db0bdb3a9c672daad5e4358c950
