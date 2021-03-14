From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 10:54:39 +0000
Message-ID: <116283.rc593880849@nixpkgs.nixlore.dev>
In-Reply-To: <116283.patch.a6121b9d472c@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev> <116283.patch.a6121b9d472c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#discussion_r593880849
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/m2r/default.nix b/pkgs/tools/text/m2r/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-JNLPEXMoiISh4RnKP+Afj9/PJp9Lrx9UYHsfuGAL7uI=";
> +  };
> +
> +  nativeBuildInputs = [
> +    docutils
> +  ];
> +
> +  buildInputs = [

If these need to be available during runtime then they should not be in `buildInputs`.
