From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-relevant-history: init package at 2022-09-15
Date: Sat, 24 Jun 2023 08:53:40 +0000
Message-ID: <238952.rc1240644619@nixpkgs.nixlore.dev>
In-Reply-To: <238952.patch.bafb64e3fb2e@nixpkgs.nixlore.dev>
References: <238952@nixpkgs.nixlore.dev> <238952.patch.bafb64e3fb2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238952#discussion_r1240644619
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-relevant-history/default.nix b/pkgs/applications/version-management/git-relevant-history/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +    repo = pname;
> +    rev = "84552324d7cb4790db86282fc61bf98a05b7a4fd";
> +    hash = "sha256-46a6TR1Hi3Lg2DTmOp1aV5Uhd4IukTojZkA3TVbTnRY=";
> +  };
> +  propagatedBuildInputs = [
> +    git git-filter-repo
> +    python3.pkgs.docopt
> +  ];

Please add metadata.
