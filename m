From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 01 Aug 2022 06:57:36 +0000
Message-ID: <176557.rc934195579@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.1b39fb2f294a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r934195579
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/matrix.nix b/nixos/lib/testing/matrix.nix
> @@ -0,0 +1,255 @@
> [...]
> +        with conditional configuration, test cases that run separately in isolated builds, and arbitrary combinations of those.
> +
> +        The commonality between these features is multiplicity, or equivalently from another perspective: choice.
> +
> +        This option constructs a hierarchy of options, where each decision to be made is represented by `<...>.matrix.<name>`.
> +        These options themselves contain `choice.<name>`, which represent the possible values for each decision.
> +
> +        The `module` submodule is special, because it duplicates and extends the entire test configuration the existed before making the decision.

```suggestion
        The `module` submodule is special, because it duplicates and extends the entire test configuration that existed before making the decision.
```
