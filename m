From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vdexExtractor: init at 0.6.0
Date: Mon, 03 Oct 2022 19:08:57 +0000
Message-ID: <138704.rc986131493@nixpkgs.nixlore.dev>
In-Reply-To: <138704.patch.3cb6cc6cf6fe@nixpkgs.nixlore.dev>
References: <138704@nixpkgs.nixlore.dev> <138704.patch.3cb6cc6cf6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138704#discussion_r986131493
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vdexExtractor/default.nix b/pkgs/development/tools/vdexExtractor/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-dSzNK1dvllmY9HcA7u0tbhDM8tY/I6GqzgAJ56mB5vE=";
> +  };
> +
> +  # No tests
> +  doCheck = false;
> +
> +  buildPhase = ''
> +    bash ./make.sh

```suggestion
    ./make.sh
```
