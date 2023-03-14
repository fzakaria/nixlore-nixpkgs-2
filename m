From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib.path.difference: init
Date: Tue, 14 Mar 2023 23:10:52 +0000
Message-ID: <209375.rc1136335049@nixpkgs.nixlore.dev>
In-Reply-To: <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
References: <209375@nixpkgs.nixlore.dev> <209375.patch.090b1f1cfbed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209375#discussion_r1136335049
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -149,6 +172,120 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
>      path + ("/" + subpath);
>  
> +  /* Determine the difference between multiple paths, including the longest
> +    common prefix and the individual suffixes between them
> +
> +    The input is an attribute set of paths, where the keys are only for naming
> +    and can be picked arbitrarily. The returned attribute set contains two
> +    attributes:

```suggestion
    The input is an attribute set of paths, where the keys are only for user convenience
    and can be chosen arbitrarily. The returned attribute set contains two
    attributes:
```
