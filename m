From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scimark: init at 4c
Date: Fri, 19 Mar 2021 20:06:41 +0000
Message-ID: <116932.rc597945940@nixpkgs.nixlore.dev>
In-Reply-To: <116932.rc597813698@nixpkgs.nixlore.dev>
References: <116932@nixpkgs.nixlore.dev> <116932.rc597813698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116932#discussion_r597945940
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scimark/default.nix b/pkgs/misc/scimark/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchurl {
> +    url = "https://math.nist.gov/scimark2/${pname}${version}.zip";
> +    hash = "sha256-kcg5vKYp0B7+bC/CmFMO/tMwxf9q6nvuFv0vRSy3MbE=";
> +  };
> +
> +  nativeBuildInputs = [
> +    unzip
> +  ];

Well, why? The original src is not "machine-generated", it doesn't change over time.
