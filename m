From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Fri, 09 Dec 2022 10:50:14 +0000
Message-ID: <205190.rc1044326594@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1211379176@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1211379176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1044326594
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path-design.md b/lib/path-design.md
> @@ -0,0 +1,177 @@
> [...]
> +Context: Relative paths can be represented as a string, a list with all the components like `[ "foo" "bar" ]` for `foo/bar`, or with an attribute set like `{ type = "relative-path"; components = [ "foo" "bar" ]; }`
> +
> +Decision: Paths are represented as strings
> +
> +
> +Arguments
> +
> +- :heavy_plus_sign: It's simpler for the end user, as one doesn't need to make sure the path is in a string representation before it can be used

```suggestion
- :heavy_plus_sign: It's simpler for the users of the library. One doesn't have to convert a path a string before it can be used.
```
