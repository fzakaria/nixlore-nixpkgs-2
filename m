From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Sat, 12 Nov 2022 21:55:04 +0000
Message-ID: <199231.rc1020810648@nixpkgs.nixlore.dev>
In-Reply-To: <199231.rc1014955230@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.rc1014955230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1020810648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/go2tv/default.nix b/pkgs/applications/video/go2tv/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    sha256 = "sha256-ZHKfBKOX3/kVR6Nc+jSmLgfmpihc6QMb6NvTFlsBr5E=";
> +  };
> +
> +  vendorSha256 = "sha256-msXfXFWXyZeT6zrRPZkBV7PEyPqYkx+JlpTWUwgFavI=";
> +
> +  doCheck = false;
> +
> +  buildInputs = [

Ah, that wasn't obvious to me. We don't need to add extra code for that but a nice short comment is enough.
