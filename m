From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Sat, 06 Aug 2022 13:51:54 +0000
Message-ID: <184591.rc939531050@nixpkgs.nixlore.dev>
In-Reply-To: <184591.patch.17819194f7e2@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.patch.17819194f7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r939531050
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/hysteria/default.nix b/pkgs/tools/networking/hysteria/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-V+umf7+qRANSNsMrU1Vij3ni6ayq/d41xSy3o+7sEHQ=";
> +  };
> +
> +  vendorSha256 = "sha256-oxCZ4+E3kffHr8ca9BKCSYcSWQ8jwpzrFs0fvCvZyJE=";
> +  proxyVendor = true;
> +
> +  doCheck = false;

Maybe you should add an explanation for why you skipped the check.
