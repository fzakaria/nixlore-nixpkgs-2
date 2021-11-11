From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packet-cli: 0.5.0 -> metal-cli 0.6.0
Date: Thu, 11 Nov 2021 16:12:51 +0000
Message-ID: <142878.rc747633315@nixpkgs.nixlore.dev>
In-Reply-To: <142878.patch.36587c22b381@nixpkgs.nixlore.dev>
References: <142878@nixpkgs.nixlore.dev> <142878.patch.36587c22b381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142878#discussion_r747633315
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/metal-cli/default.nix b/pkgs/development/tools/metal-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  vendorSha256 = "sha256-ifSfeJjrZI1Hrsq64zAGBiLVc8GKvq+Ddg26gQooyTs=";
> +
> +  postInstall = ''
> +    ln -s $out/bin/metal-cli $out/bin/metal
> +  '';
> +
> +  doCheck = false;

Please always add comments why tests are disabled.
