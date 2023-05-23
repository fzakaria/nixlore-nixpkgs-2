From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/legit: init
Date: Tue, 23 May 2023 16:08:34 +0000
Message-ID: <233619.rc1202633567@nixpkgs.nixlore.dev>
In-Reply-To: <233619.patch.bb74cd2822a7@nixpkgs.nixlore.dev>
References: <233619@nixpkgs.nixlore.dev> <233619.patch.bb74cd2822a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233619#discussion_r1202633567
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/legit-web/default.nix b/pkgs/applications/version-management/legit-web/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    repo = "legit";
> +    owner = "icyphox";
> +    rev = "v${version}";
> +    sha256 = "sha256-Y0lfbe4xBCj80z07mLFIiX+shvntYAHiW2Uw7h94jrE=";
> +  };
> +
> +  vendorSha256 = "sha256-RAUSYCtP4rcJ2zIBXfPAEZWD1VSfr3d4MrmUMiPpjK8=";

```suggestion
  vendorHash = "sha256-RAUSYCtP4rcJ2zIBXfPAEZWD1VSfr3d4MrmUMiPpjK8=";
```
