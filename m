From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dkh: init at 1.2
Date: Thu, 08 Jul 2021 22:38:51 +0000
Message-ID: <129663.rc666560797@nixpkgs.nixlore.dev>
In-Reply-To: <129663.patch.43b68c4bca07@nixpkgs.nixlore.dev>
References: <129663@nixpkgs.nixlore.dev> <129663.patch.43b68c4bca07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129663#discussion_r666560797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/dkh/default.nix b/pkgs/applications/science/chemistry/dkh/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchFromGitHub  {
> +    owner = "psi4";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256= "1wb4qmb9f8rnrwnnw1gdhzx1fmhy628bxfrg56khxy3j5ljxkhck";
> +  };
> +

```suggestion

  nativeBuildInputs = [
    gfortran
    cmake
  ];

```
