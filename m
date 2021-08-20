From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.detectron2: init at 0.2.1
Date: Fri, 20 Aug 2021 21:46:17 +0000
Message-ID: <120517.rc693233966@nixpkgs.nixlore.dev>
In-Reply-To: <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
References: <120517@nixpkgs.nixlore.dev> <120517.patch.d30008be1110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120517#discussion_r693233966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/detectron2/default.nix b/pkgs/development/python-modules/detectron2/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "facebookresearch";
> +    repo = name;
> +    rev = "v${version}";
> +    sha256 = "15fvf38vaxmnf5yhnn0dk9smf9gmkbs3mp1jfpxzxh4s3r05fvgd";
> +  };
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
