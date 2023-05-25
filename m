From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charasay: init at 2.0.0
Date: Thu, 25 May 2023 19:21:33 +0000
Message-ID: <234029.rc1205921091@nixpkgs.nixlore.dev>
In-Reply-To: <234029.patch.44ac2336097f@nixpkgs.nixlore.dev>
References: <234029@nixpkgs.nixlore.dev> <234029.patch.44ac2336097f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234029#discussion_r1205921091
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/charasay/default.nix b/pkgs/tools/misc/charasay/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "latipun7";
> +    repo = pname;
> +    rev = "${version}";
> +    hash = "sha256-99lMXgSHgxKc0GHnRRciMoZ+rQJyMAx+27fj6NkXxds=";
> +  };
> +
> +  cargoHash = "sha256-bLzk/IgQniu04VZCaaCETEQxLtesMtJuBBWezYecN0A=";

```suggestion
    rev = "v${version}";
    hash = "sha256-99lMXgSHgxKc0GHnRRciMoZ+rQJyMAx+27fj6NkXxds=";
  };

  cargoHash = "sha256-0la16XinseOXPH2mvdYD7ZquvF2dju4UPBwl5VrTEZA=";
```
