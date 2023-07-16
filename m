From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pat: init at 0.15.0
Date: Sun, 16 Jul 2023 15:46:47 +0000
Message-ID: <243769.rc1264704810@nixpkgs.nixlore.dev>
In-Reply-To: <243769.rc1264683024@nixpkgs.nixlore.dev>
References: <243769@nixpkgs.nixlore.dev> <243769.rc1264683024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243769#discussion_r1264704810
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/pat/default.nix b/pkgs/applications/radio/pat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "la5nta";
> +    repo = "pat";
> +    rev = "v${version}";
> +    hash = "sha256-ydv7RQ6MJ+ifWr+babdsDRnaS7DSAU+jiFJkQszy/Ro=";
> +  };
> +
> +  vendorHash = "sha256-TMi5l9qzhhtdJKMkKdy7kiEJJ5UPPJLkfholl+dm/78=";
> +

Tested working as expected. Updated in latest.
