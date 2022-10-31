From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Mon, 31 Oct 2022 20:25:51 +0000
Message-ID: <198093.rc1009840313@nixpkgs.nixlore.dev>
In-Reply-To: <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.patch.77aed4002728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1009840313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,77 +1,107 @@
> [...]
> -
> -  propagatedBuildInputs = [ readline ncurses which libtool ];
> -
>    meta = with lib; {
> -    broken = stdenv.isDarwin;
>      description = "Simulation environment for empirically-based simulations of neurons and networks of neurons";
> 
>      longDescription = "NEURON is a simulation environment for developing and exercising models of

```suggestion
    longDescription = ''
      NEURON is a simulation environment for developing and exercising models of
```
This should be a proper multiline string
