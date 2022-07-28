From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Thu, 28 Jul 2022 22:41:41 +0000
Message-ID: <176557.rc932732876@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r932732876
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -415,3 +475,120 @@ import ./make-test-python.nix
> [...]
> +  recurseForDerivations = true;
> +  # …
> +}
> +```
> +
> +It has picked up on the `matrix` and only returns the derivations constructed for each choice.
> +
> +The test related options such as `nodes` at the root of the test configuration still exist there, but are not demanded by `runTest`, so only their copies at each of the choices are evaluated. Hence, the "root" can see the consequences of the choices.

```suggestion
The test related options such as `nodes` at the root of the test configuration still exist there, but are not required by `runTest`, so only their copies at each of the choices are evaluated. Hence, the "root" can see the consequences of the choices.
```



> Hence, the "root" can see the consequences of the choices.


What does this mean? What does "see" mean? What are "consequences"?
