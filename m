From: "adrian-gierakowski" <adrian-gierakowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Tue, 11 May 2021 19:21:15 +0000
Message-ID: <122608.rc630458003@nixpkgs.nixlore.dev>
In-Reply-To: <122608.rc630397260@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.rc630397260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r630458003
X-GitHub-Login: adrian-gierakowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/popularity_contest.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/popularity_contest.py
> @@ -0,0 +1,403 @@
> +# IMPORTANT: Making changes?
> +#
> +# Validate your changes with python3 ./closure-graph.py --test

fixed in 7c1218707d88ba39f779111fb3b42c933e8fe4ff
