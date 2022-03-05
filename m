From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tubular: init at 2022.2.1
Date: Sat, 05 Mar 2022 22:40:25 +0000
Message-ID: <161538.rc820155113@nixpkgs.nixlore.dev>
In-Reply-To: <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
References: <161538@nixpkgs.nixlore.dev> <161538.patch.19ee5768a67d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161538#discussion_r820155113
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tubular/default.nix b/pkgs/tools/networking/tubular/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-nK+YxHFy88mEQAcPt2gGz5JwA3G99YQf5wPjsTqCavc=";
> +  };
> +
> +  vendorSha256 = null;

Why no sha256?
