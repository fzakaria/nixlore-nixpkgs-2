From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Mon, 03 Oct 2022 08:53:10 +0000
Message-ID: <122608.rc985531950@nixpkgs.nixlore.dev>
In-Reply-To: <122608.r1128002594@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev> <122608.r1128002594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#discussion_r985531950
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py b/pkgs/build-support/flatten-references-graph/src/flatten_references_graph/__main__.py
> @@ -0,0 +1,48 @@
> +import json as json
> +import sys as sys
> +
> +from .lib import debug, load_json
> +from .flatten_references_graph import flatten_references_graph
> +
> +
> +def main_impl(file_path):

This is some good machinery. But this module needs a documentation on what it does, what is the format of `file_path` here, and what it will output.
