From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftctl: init at 0.15.0
Date: Thu, 21 Oct 2021 17:49:07 +0000
Message-ID: <138494.rc733916966@nixpkgs.nixlore.dev>
In-Reply-To: <138494.patch.3f2049618a91@nixpkgs.nixlore.dev>
References: <138494@nixpkgs.nixlore.dev> <138494.patch.3f2049618a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138494#discussion_r733916966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "cloudskiff";
> +    repo = "driftctl";
> +    rev = "v${version}";
> +    sha256 = "sha256-rWC4jqquVWJmHV/dnH+DsxlNiAY01xnq9z0/owS4Yis=";
> +  };
> +  vendorSha256 = "sha256-d8vASP8KnUeUkaHRU8kCE7FCt2QLGu5ET5BN3GM2O9c=";

```suggestion
  };

  vendorSha256 = "sha256-d8vASP8KnUeUkaHRU8kCE7FCt2QLGu5ET5BN3GM2O9c=";
```
