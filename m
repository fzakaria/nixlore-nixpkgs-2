From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-launcher-desktop: init at 1.5.4
Date: Thu, 10 Mar 2022 14:07:13 +0000
Message-ID: <163182.rc823754187@nixpkgs.nixlore.dev>
In-Reply-To: <163182.rc823750682@nixpkgs.nixlore.dev>
References: <163182@nixpkgs.nixlore.dev> <163182.rc823750682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163182#discussion_r823754187
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sway-launcher-desktop/default.nix b/pkgs/applications/misc/sway-launcher-desktop/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "sway-launcher-desktop";
> +  version = "1.5.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "Biont";
> +    repo = "sway-launcher-desktop";
> +    rev = "v${version}";
> +    sha256 = "sha256-Fm+R5Wkwgvu2hBLzySVz6k6fjF8tpJ5dY5Hiow+Qa8c=";

That's strange, yeah. Fixed.
