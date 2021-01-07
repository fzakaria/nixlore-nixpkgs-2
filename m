From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitjacker: init at 0.0.2
Date: Thu, 07 Jan 2021 13:33:01 +0000
Message-ID: <107618.rc553328585@nixpkgs.nixlore.dev>
In-Reply-To: <107618.patch.44f39b8420bf@nixpkgs.nixlore.dev>
References: <107618@nixpkgs.nixlore.dev> <107618.patch.44f39b8420bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107618#discussion_r553328585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gitjacker/default.nix b/pkgs/tools/security/gitjacker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    repo = "gitjacker";
> +    rev = "v${version}";
> +    sha256 = "0fg95i2y8sj7dsvqj8mx0k5pps7d0h1i4a3lk85l8jjab4kxx8h9";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  propagatedBuildInputs = [ git ];

This should be part of buildGoModule.
