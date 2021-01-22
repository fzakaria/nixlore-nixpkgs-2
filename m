From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Fri, 22 Jan 2021 10:25:34 +0000
Message-ID: <109393.rc562534518@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.0dc5f1f6d66c@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.0dc5f1f6d66c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r562534518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee.nix b/pkgs/applications/networking/bee/bee.nix
> @@ -0,0 +1,83 @@
> [...]
> +    rev = versionSpec.rev;
> +    sha256 = versionSpec.sha256;
> +  };
> +
> +  # TODO is this needed? for what?
> +  # goPackagePath = "github.com/ethersphere/bee";
> +
> +  nativeBuildInputs = with pkgs; [ coreutils ];

```suggestion
  nativeBuildInputs = [ coreutils ];
```
