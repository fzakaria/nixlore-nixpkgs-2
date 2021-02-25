From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mslink: init at 1.3
Date: Thu, 25 Feb 2021 10:37:12 +0000
Message-ID: <114281.rc582725368@nixpkgs.nixlore.dev>
In-Reply-To: <114281.patch.2e5fa27df940@nixpkgs.nixlore.dev>
References: <114281@nixpkgs.nixlore.dev> <114281.patch.2e5fa27df940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114281#discussion_r582725368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mslink/default.nix b/pkgs/tools/misc/mslink/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "http://www.mamachine.org/mslink/mslink_v${version}.tar.gz";
> +    sha256 = "1qiwqa6w2in6gk4sxiy37c2wwpakin6l2ad2cf5s7ij96z2ijgqg";
> +  };
> +
> +  preBuild = ''
> +    rm mslink # clean up shipped executable

Please move this into postPatch.
