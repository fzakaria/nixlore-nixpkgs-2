From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vowpal-wabbit: init at 8.9.2
Date: Wed, 17 Mar 2021 21:19:05 +0000
Message-ID: <116645.rc596390091@nixpkgs.nixlore.dev>
In-Reply-To: <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
References: <116645@nixpkgs.nixlore.dev> <116645.patch.0cb42bf343b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116645#discussion_r596390091
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix b/pkgs/applications/science/machine-learning/vowpal-wabbit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [
> +    boost169
> +    rapidjson
> +    zlib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=Release"

This is already taken care of by the default CMake parameters.
```suggestion
```
