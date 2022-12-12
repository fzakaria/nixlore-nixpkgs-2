From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Mon, 12 Dec 2022 21:26:16 +0000
Message-ID: <205190.rc1046405940@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1214354770@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1214354770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1046405940
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.md b/lib/path.md
> @@ -0,0 +1,196 @@
> [...]
> +[relrepr]: #subpath-representation
> +
> +Observing: Subpaths such as `foo/bar` can be represented in various ways:
> +- string: `"foo/bar"`
> +- list with all the components: `[ "foo" "bar" ]`
> +- attribute set: `{ type = "relative-path"; components = [ "foo" "bar" ]; }`
> +
> +Considering: Paths should be as safe to use as possible, we should generate string outputs in the library and not encourage users to do that instead by returning lists.

```suggestion
Considering: Paths should be as safe to use as possible. We should generate string outputs in the library and not encourage users to do that themselves.
```
