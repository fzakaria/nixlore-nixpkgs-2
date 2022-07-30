From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dealii: init at 9.4.0
Date: Sat, 30 Jul 2022 13:53:38 +0000
Message-ID: <181948.rc933809286@nixpkgs.nixlore.dev>
In-Reply-To: <181948.patch.23b79b96674a@nixpkgs.nixlore.dev>
References: <181948@nixpkgs.nixlore.dev> <181948.patch.23b79b96674a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181948#discussion_r933809286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/dealii/default.nix b/pkgs/development/libraries/science/math/dealii/default.nix
> @@ -0,0 +1,183 @@
> [...]
> +      sed -i 's#"https://www.dealii.org/images/#"images/#g' $f
> +    done
> +  '';
> +
> +  doCheck = true;
> +  preCheck = ''
> +    export LD_LIBRARY_PATH=$(pwd)/lib:$LD_LIBRARY_PATH
> +    export PATH=${mpi}/bin:$PATH

Usw $PWD
