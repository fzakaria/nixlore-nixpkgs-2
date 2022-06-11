From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Sat, 11 Jun 2022 16:22:49 +0000
Message-ID: <173937.rc895043144@nixpkgs.nixlore.dev>
In-Reply-To: <173937.patch.445f0e645e3d@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.patch.445f0e645e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r895043144
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,124 @@
> [...]
> +  version = "17_beta";
> +
> +  src = fetchFromGitHub {
> +    owner = "OpenVPN";
> +    repo = "openvpn3-linux";
> +    rev = "v${version}";
> +    sha256 = "sha256-ITSnC105YNYFW1M2bOASFemPZAh+HETIzX2ofABWTho=";
> +  };

```suggestion
  };
  
```
