From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] synfigstudio: 1.0.2 -> 1.5.1, unbreak, expose sub-packages
Date: Sat, 25 Jun 2022 18:27:52 +0000
Message-ID: <179015.rc906711545@nixpkgs.nixlore.dev>
In-Reply-To: <179015.patch.8f2e02bee706@nixpkgs.nixlore.dev>
References: <179015@nixpkgs.nixlore.dev> <179015.patch.8f2e02bee706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179015#discussion_r906711545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/synfigstudio/default.nix b/pkgs/applications/graphics/synfigstudio/default.nix
> @@ -1,122 +1,136 @@
> [...]
> -  version = "1.0.2";
> +  version = "1.5.1";
> +  src = fetchFromGitHub {
> +      repo   = "synfig";
> +      owner  = "synfig";
> +      rev    = "v${version}";
> +      hash = "sha256-9vBYESaSgW/1FWH2uFBvPiYvxLlX0LLNnd4S7ACJcwI=";
> +  };

```suggestion
    owner  = "synfig";
    repo   = "synfig";
    rev    = "v${version}";
    hash = "sha256-9vBYESaSgW/1FWH2uFBvPiYvxLlX0LLNnd4S7ACJcwI=";
  };
```

We are using 2 spaces for nix files.
