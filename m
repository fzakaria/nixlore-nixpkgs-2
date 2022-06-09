From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esshader: init at unstable-2020-08-09
Date: Thu, 09 Jun 2022 00:39:19 +0000
Message-ID: <175595.rc892975230@nixpkgs.nixlore.dev>
In-Reply-To: <175595.patch.28cc406b1276@nixpkgs.nixlore.dev>
References: <175595@nixpkgs.nixlore.dev> <175595.patch.28cc406b1276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175595#discussion_r892975230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/esshader/default.nix b/pkgs/tools/graphics/esshader/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cmcsun";
> +    repo = "esshader";
> +    rev = "506eb02f3de52d3d1f4d81ac9ee145655216dee5";
> +    sha256 = "sha256-euxJw7CqOwi6Ndzalps37kDr5oOIL3tZICCfmxsujfk=";
> +  };
> +
> +  patchPhase = ''

This should be postPatch to not break patches.
