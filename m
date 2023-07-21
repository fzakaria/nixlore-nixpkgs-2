From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.path.subpath.components`: init
Date: Fri, 21 Jul 2023 07:38:41 +0000
Message-ID: <242695.rc1270329791@nixpkgs.nixlore.dev>
In-Reply-To: <242695.patch.407db583c542@nixpkgs.nixlore.dev>
References: <242695@nixpkgs.nixlore.dev> <242695.patch.407db583c542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242695#discussion_r1270329791
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/README.md b/lib/path/README.md
> @@ -187,6 +187,27 @@ Decision: All functions remove trailing slashes in their results.
> 
> +### Prefer returning subpaths over components
> +[subpath-preference]: #prefer-returning-subpaths-over-components
> +
> +Observing: Functions could return subpaths or lists of path component strings.
> +
> +Considering: Subpaths are used as inputs for some functions, also using them for outputs makes the library more consistent and composable.

```suggestion
Considering: Subpaths are used as inputs for some functions. Using them for outputs, too, makes the library more consistent and composable.
```
