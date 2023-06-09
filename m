From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib`: Working with nested attrsets of packages
Date: Fri, 09 Jun 2023 21:08:08 +0000
Message-ID: <202517.rc1224779053@nixpkgs.nixlore.dev>
In-Reply-To: <202517.patch.3031370f8039@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev> <202517.patch.3031370f8039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517#discussion_r1224779053
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -125,6 +125,44 @@ rec {
> [...]
> +    up to paths where `<upTo>` returns `true`.
> +
> +    Type:
> +      joinAttrsRecursive ::
> +        (listOf str -> str) ->
> +        (listOf str -> attrs -> bool) ->
> +        attrs ->
> +        attrs

```suggestion
        (listOf str -> str) ->             # joinPath
        (listOf str -> attrs -> bool) ->   # upTo
        attrs ->
        attrs
```
