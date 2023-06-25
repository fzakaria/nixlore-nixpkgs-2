From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notation: init at 1.0.0-rc.7
Date: Sun, 25 Jun 2023 04:23:34 +0000
Message-ID: <239545.rc1241025182@nixpkgs.nixlore.dev>
In-Reply-To: <239545.patch.d954e0153f63@nixpkgs.nixlore.dev>
References: <239545@nixpkgs.nixlore.dev> <239545.patch.d954e0153f63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239545#discussion_r1241025182
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/notation/default.nix b/pkgs/tools/security/notation/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-EM2QunSL88Am3zgKwgI94jET3xaVfvsa4MCtMZ3ejjU=";
> +  };
> +
> +  vendorHash = "sha256-88PCnIm7nQB8jLzrfVOyDLXWX7RZeT31n1cwvb4Qza0=";
> +
> +  excludedPackages = [ "./test" ];

Please add a comment about why tests are excluded.
