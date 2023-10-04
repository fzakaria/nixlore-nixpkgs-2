From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Wed, 04 Oct 2023 20:27:38 +0000
Message-ID: <258863.rc1346421890@nixpkgs.nixlore.dev>
In-Reply-To: <258863.r1658419087@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev> <258863.r1658419087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#discussion_r1346421890
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/sirius/default.nix b/pkgs/development/libraries/science/chemistry/sirius/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    mpiCheckPhaseHook
> +    openssh
> +  ];
> +
> +  meta = with lib; {
> +    description = " Domain specific library for electronic structure calculations";

```suggestion
    description = "Domain specific library for electronic structure calculations";
```
