From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark-gfm: init at 0.29.0.gfm.0
Date: Thu, 26 Nov 2020 01:16:55 +0000
Message-ID: <103809.rc530719503@nixpkgs.nixlore.dev>
In-Reply-To: <103809.patch.b20fa360b0b6@nixpkgs.nixlore.dev>
References: <103809@nixpkgs.nixlore.dev> <103809.patch.b20fa360b0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103809#discussion_r530719503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark-gfm/default.nix b/pkgs/development/libraries/cmark-gfm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    owner = "github";
> +    repo = "cmark-gfm";
> +    rev = version;
> +    sha256 = "0wfr3xwl4wria8vld71flv6vpsdj9aj81yqvj0azidyb8p229a1l";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;

```suggestion
  # tests load the library dynamically which for unknown reason failed
  doCheck = false;
```
