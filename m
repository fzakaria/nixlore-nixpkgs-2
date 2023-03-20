From: "justinabrahms" <justinabrahms@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbom-scorecard: init as 0.0.6
Date: Mon, 20 Mar 2023 20:49:43 +0000
Message-ID: <222026.rc1142663065@nixpkgs.nixlore.dev>
In-Reply-To: <222026.rc1141590711@nixpkgs.nixlore.dev>
References: <222026@nixpkgs.nixlore.dev> <222026.rc1141590711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222026#discussion_r1142663065
X-GitHub-Login: justinabrahms
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sbom-scorecard/default.nix b/pkgs/tools/misc/sbom-scorecard/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  pname = "sbom-scorecard";
> +  version = "0.0.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "eBay";
> +    repo = "sbom-scorecard";
> +    rev = "${version}";
> +    hash = "sha256-XE+c1IhtC5dHdVTQbtSqQky2Drwgd5ADzH8DdtJhYfA=";

Gotcha. This is something already known to the nix community. All good from my perspective. :)
