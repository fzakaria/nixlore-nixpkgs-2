From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-grpc-web: init at 1.2.1
Date: Sat, 31 Jul 2021 09:42:05 +0000
Message-ID: <132095.rc680336990@nixpkgs.nixlore.dev>
In-Reply-To: <132095.patch.970b2d4c1052@nixpkgs.nixlore.dev>
References: <132095@nixpkgs.nixlore.dev> <132095.patch.970b2d4c1052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132095#discussion_r680336990
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-grpc-web/default.nix b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  # remove once PR merged
> +  # https://github.com/grpc/grpc-web/pull/1107
> +  patches = [
> +    (fetchpatch {
> +      name = "add-prefix";
> +      url = "https://patch-diff.githubusercontent.com/raw/grpc/grpc-web/pull/1107.patch";

Please use the URL for the commit, rather than for the PR.  (Because the PR is still open, it can be updated, and then the hash would break.)
