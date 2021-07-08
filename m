From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CP2K: init at 8.2.0
Date: Thu, 08 Jul 2021 15:17:42 +0000
Message-ID: <129662.rc666290910@nixpkgs.nixlore.dev>
In-Reply-To: <129662.patch.e503e43a03db@nixpkgs.nixlore.dev>
References: <129662@nixpkgs.nixlore.dev> <129662.patch.e503e43a03db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129662#discussion_r666290910
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/cp2k/default.nix b/pkgs/applications/science/chemistry/cp2k/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +  '';
> +
> +  passthru = { inherit mpi; };
> +
> +  meta = with lib; {
> +    description = "Quantum chemistry and solid state physics program";
> +    homepage = "https://www.cp2k.org";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl2Plus;
```
