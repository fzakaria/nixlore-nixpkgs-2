From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ml-collections: init at 0.1.0
Date: Fri, 12 Nov 2021 16:23:22 +0000
Message-ID: <137768.rc748419306@nixpkgs.nixlore.dev>
In-Reply-To: <137768.patch.c944c6a3707c@nixpkgs.nixlore.dev>
References: <137768@nixpkgs.nixlore.dev> <137768.patch.c944c6a3707c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137768#discussion_r748419306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ml-collections/default.nix b/pkgs/development/python-modules/ml-collections/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    inherit version;
> +    pname = "ml_collections";
> +    sha256 = "0g6gxfz8g6fh1sghys869ylxgpda9hq7ylc8jw05608l3k6pz8ar";
> +  };
> +
> +  # The pypi source archive does not include requirements.txt or
> +  # requirements-test.txt. See https://github.com/google/ml_collections/issues/7.
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
