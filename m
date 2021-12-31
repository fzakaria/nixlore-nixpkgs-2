From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Fri, 31 Dec 2021 04:57:20 +0000
Message-ID: <152869.rc776925722@nixpkgs.nixlore.dev>
In-Reply-To: <152869.patch.9e0ad1cf1f18@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev> <152869.patch.9e0ad1cf1f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#discussion_r776925722
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pcp/default.nix b/pkgs/tools/misc/pcp/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "pcp";
> +    rev = "v${version}";
> +    sha256 = "sha256-aZO8VuOiYhOPctFKZ6a2psJB0lKHlPc+NLy2RWDU4JI=";
> +  };
> +
> +  vendorSha256 = "sha256-fXDOOxkl4Rws28uUmOO4MxljrJPIXgWo9YYkKazr18A=";
> +
> +  runVend = true;

This doesn't seem to be needed on darwin or linux?
