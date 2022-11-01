From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Tue, 01 Nov 2022 14:52:37 +0000
Message-ID: <198093.rc1010523937@nixpkgs.nixlore.dev>
In-Reply-To: <198093.rc1010277084@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev> <198093.rc1010277084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#discussion_r1010523937
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/neuron/default.nix b/pkgs/applications/science/biology/neuron/default.nix
> @@ -1,94 +1,103 @@
> [...]
> -  buildInputs = [ ncurses readline python iv ]
> -    ++ lib.optional useMpi mpi;
> -
> +  pname = "neuron";
> +  version = "8.2.1";
> +  # format is for pythonModule conversion
> +  format = "other";
> +  propagatedBuildInputs = [

I have now tested and adjusted, thank you for pointing it out.
