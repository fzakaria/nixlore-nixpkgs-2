From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entwine: init at unstable-2022-08-03
Date: Fri, 02 Sep 2022 16:39:15 +0000
Message-ID: <189479.rc961851657@nixpkgs.nixlore.dev>
In-Reply-To: <189479.patch.dcd536f6005b@nixpkgs.nixlore.dev>
References: <189479@nixpkgs.nixlore.dev> <189479.patch.dcd536f6005b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189479#discussion_r961851657
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/entwine/default.nix b/pkgs/applications/graphics/entwine/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "Point cloud organization for massive datasets";
> +    homepage = "https://entwine.io/";
> +    license = licenses.lgpl2;

`lgpl2` is unclear, use `lgpl2Plus` or `lgpl2Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
