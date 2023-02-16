From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaycal: init at 3.9.10
Date: Thu, 16 Feb 2023 07:19:39 +0000
Message-ID: <187303.rc1108094284@nixpkgs.nixlore.dev>
In-Reply-To: <187303.patch.8e89e1cd8bca@nixpkgs.nixlore.dev>
References: <187303@nixpkgs.nixlore.dev> <187303.patch.8e89e1cd8bca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187303#discussion_r1108094284
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/displaycal/default.nix b/pkgs/applications/graphics/displaycal/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +
> +  src = fetchPypi {
> +    pname = "DisplayCAL";
> +    inherit version;
> +    sha256 = "sha256-oDHDVb0zuAC49yPfmNe7xuFKaA1BRZGr75XwsLqugHs=";
> +  };
> +
> +  nativeBuildInputs = [

can be removed
