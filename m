From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Sat, 24 Dec 2022 01:59:31 +0000
Message-ID: <198093.rc1056713754@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1056713754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,108 @@
> [...]
> -    ];
> -    license     = licenses.bsd3;
> -    homepage    = "http://www.neuron.yale.edu/neuron";
> -    maintainers = [ maintainers.adev ];
> -    # source claims it's only tested for x86 and powerpc
> -    platforms   = platforms.x86_64 ++ platforms.i686;
> +    description =
> +      "Simulation environment for empirically-based simulations of neurons and networks of neurons";

```suggestion
    description = "Simulation environment for empirically-based simulations of neurons and networks of neurons";
```
