From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.piaf: init 0.1.0
Date: Tue, 02 Nov 2021 13:02:02 +0000
Message-ID: <143129.rc741032526@nixpkgs.nixlore.dev>
In-Reply-To: <143129.rc740757725@nixpkgs.nixlore.dev>
References: <143129@nixpkgs.nixlore.dev> <143129.rc740757725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143129#discussion_r741032526
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gluten/default.nix b/pkgs/development/ocaml-modules/gluten/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  doCheck = false; # No tests
> +
> +  meta = {
> +    description = "An implementation of a platform specific runtime code for driving network libraries based on state machines, such as http/af, h2 and websocketaf";
> +    license = lib.licenses.bsd3;
> +    homepage = "https://github.com/anmonteiro/gluten";
> +    maintainers = with lib.maintainers; [ anmonteiro superherointj ];

I have an agreement with @anmonteiro that every time I package one of his packages I should add him as maintainer. I have been porting the packages from [his overlay](https://github.com/anmonteiro/nix-overlays).
