From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woodpecker: init at 0.15.1
Date: Wed, 20 Apr 2022 19:56:40 +0000
Message-ID: <169470.rc854503638@nixpkgs.nixlore.dev>
In-Reply-To: <169470.patch.d4b26e90569d@nixpkgs.nixlore.dev>
References: <169470@nixpkgs.nixlore.dev> <169470.patch.d4b26e90569d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169470#discussion_r854503638
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  version = "0.15.1";
> +  pname = "woodpecker-cli";
> +  revision = "v${version}";
> +
> +  vendorSha256 = null;
> +
> +  doCheck = true;

this defaults to true so it isn't required
