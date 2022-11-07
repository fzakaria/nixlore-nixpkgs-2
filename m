From: "gdamjan" <gdamjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go2tv: init at 1.13.0
Date: Mon, 07 Nov 2022 10:40:39 +0000
Message-ID: <199231.rc1015264761@nixpkgs.nixlore.dev>
In-Reply-To: <199231.rc1014955230@nixpkgs.nixlore.dev>
References: <199231@nixpkgs.nixlore.dev> <199231.rc1014955230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199231#discussion_r1015264761
X-GitHub-Login: gdamjan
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

I've improved it somewhat now, does it make more sense?
