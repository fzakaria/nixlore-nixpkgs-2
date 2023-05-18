From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-one-mono: init at 1.2.0
Date: Thu, 18 May 2023 08:59:30 +0000
Message-ID: <232467.rc1197578856@nixpkgs.nixlore.dev>
In-Reply-To: <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
References: <232467@nixpkgs.nixlore.dev> <232467.patch.89a924d1659e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232467#discussion_r1197578856
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "intel-one-mono";
> +  version = "1.2.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/intel/intel-one-mono/releases/download/V${version}/ttf.zip";
> +    sha256 = "sha256-uZRRiwjBr3Cm10uh0ji65+ipSkKSKa8VOx8ZVrZOJKI=";
> +    stripRoot = false;
> +  };

You might wan't to add a comment that this is in this case more efficient then using the fetchFromGitHub wrapper because there are more files in the release
