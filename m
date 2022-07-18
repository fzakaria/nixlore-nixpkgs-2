From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clhep: init at 2.4.5.3
Date: Mon, 18 Jul 2022 04:14:13 +0000
Message-ID: <181777.rc922960792@nixpkgs.nixlore.dev>
In-Reply-To: <181777.patch.8d10015d3a99@nixpkgs.nixlore.dev>
References: <181777@nixpkgs.nixlore.dev> <181777.patch.8d10015d3a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181777#discussion_r922960792
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/clhep/default.nix b/pkgs/development/libraries/physics/clhep/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  postPatch = ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace "clhep_ensure_out_of_source_build()" ""
> +  '';
> +
> +  nativeBuildInputs =  [

Extra space before the `[`.
