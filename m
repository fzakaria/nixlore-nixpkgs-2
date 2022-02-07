From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polar: init at 1.3.0
Date: Mon, 07 Feb 2022 10:50:27 +0000
Message-ID: <146421.rc800532358@nixpkgs.nixlore.dev>
In-Reply-To: <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
References: <146421@nixpkgs.nixlore.dev> <146421.patch.7bdc7dcdfcb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146421#discussion_r800532358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polar/default.nix b/pkgs/applications/blockchains/polar/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    url = "https://github.com/jamaljsr/polar/releases/download/v${version}/${pname}-linux-amd64-v${version}.deb";
> +    hash = "sha256:0wq40qf33wmyfbf5xrlqjpamfgc71nrfdkq7yn4ai0vk0vpbjcj3";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook dpkg ];
> +
> +  buildInputs = [
> +      curl

```suggestion
    curl
```
