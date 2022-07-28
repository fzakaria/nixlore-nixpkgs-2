From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 23:25:01 +0000
Message-ID: <176557.rc932750824@nixpkgs.nixlore.dev>
In-Reply-To: <176557@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932750824
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/run.nix b/nixos/lib/testing/run.nix
> @@ -0,0 +1,57 @@
> [...]
> +in
> +{
> +  options = {
> +    passthru = mkOption {
> +      type = types.lazyAttrsOf types.raw;
> +      description = mdDoc ''
> +        Attributes to add to the returned derivations,
> +        but are not necessarily part of the build.

```suggestion
        which are not necessarily part of the build.
```
