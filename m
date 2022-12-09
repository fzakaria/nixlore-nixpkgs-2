From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 11:22:50 +0000
Message-ID: <205190.rc1044354501@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044354501
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Context: Relative paths can contain trailing slashes, like `foo/`, indicating that the path points to a directory and not a file
> +
> +Decision: All functions remove trailing slashes in their results
> +
> +
> +Arguments
> +
> +- :heavy_plus_sign: It enables the law that if `normalise p == normalise q` then `$(stat p) == $(stat q)`.

How is that? Could you add a line of explanation.
