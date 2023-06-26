From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notation: init at 1.0.0-rc.7
Date: Mon, 26 Jun 2023 15:23:47 +0000
Message-ID: <239545.rc1242371260@nixpkgs.nixlore.dev>
In-Reply-To: <239545.rc1241227249@nixpkgs.nixlore.dev>
References: <239545@nixpkgs.nixlore.dev> <239545.rc1241227249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239545#discussion_r1242371260
X-GitHub-Login: aaronjheng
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

I understand. I want to express that this is a Go sub-module and cannot be built directly. And it is just an e2e test suite. I don't want it to be too verbose. Any suggestions?
