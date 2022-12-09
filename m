From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 21:10:45 +0000
Message-ID: <205190.rc1044845525@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1043858919@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1043858919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044845525
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +
> +
> +### Parents
> +[parents]: #parents
> +
> +Context: Relative paths can have `..` components, which refer to the parent directory
> +
> +Decision: `..` path components in relative paths are not supported, nor as inputs nor as outputs.

Sounds good, I'm now calling it "subpath" instead of "relative path" everywhere
