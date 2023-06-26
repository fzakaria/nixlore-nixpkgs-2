From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notation: init at 1.0.0-rc.7
Date: Mon, 26 Jun 2023 14:55:57 +0000
Message-ID: <239545.rc1242333855@nixpkgs.nixlore.dev>
In-Reply-To: <239545.rc1241227249@nixpkgs.nixlore.dev>
References: <239545@nixpkgs.nixlore.dev> <239545.rc1241227249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239545#discussion_r1242333855
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notation/default.nix b/pkgs/tools/security/notation/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-EM2QunSL88Am3zgKwgI94jET3xaVfvsa4MCtMZ3ejjU=";
> +  };
> +
> +  vendorHash = "sha256-88PCnIm7nQB8jLzrfVOyDLXWX7RZeT31n1cwvb4Qza0=";
> +
> +  # Disable e2e tests
> +  excludedPackages = [ "./test" ];

@aaronjheng I'm really sorry to still bother you, please make the comment explain why the test is failing.
