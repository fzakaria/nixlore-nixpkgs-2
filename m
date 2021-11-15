From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/agate: init
Date: Mon, 15 Nov 2021 17:55:33 +0000
Message-ID: <141650.rc749558406@nixpkgs.nixlore.dev>
In-Reply-To: <141650.patch.354b24078289@nixpkgs.nixlore.dev>
References: <141650@nixpkgs.nixlore.dev> <141650.patch.354b24078289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141650#discussion_r749558406
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
> @@ -1,17 +1,17 @@
> [...]
> +  version = "3.1.3";
>  
>    src = fetchFromGitHub {
>      owner = "mbrubeck";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-miIMz4Lk4R5So96Ceqe1Fl5ozpf47qWq0GgtKFDDCCA=";
> +    sha256 = "sha256-gI03MJgqU+nTBJBNoj1kI/UOfXVQUcwZsRS9bK8ffU4=";

```suggestion
    sha256 = "sha256-lul5MF4Ni1UcnX4Ah5szE02/IENR/lMoTpKRd5/4JrA=";
```
