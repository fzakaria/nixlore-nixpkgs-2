From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flottbot: init at 0.11.0
Date: Tue, 08 Aug 2023 09:56:47 +0000
Message-ID: <229444.rc1286891877@nixpkgs.nixlore.dev>
In-Reply-To: <229444.rc1285747151@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev> <229444.rc1285747151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444#discussion_r1286891877
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "538c2SkyOYmm84yM0svbPeJtSIMHRI6mot8MIP5wBfc=";
> +  };
> +
> +  vendorSha256 = "sha256-6j1nQBlFqd78v/CNV7ivwYZ5CEzGh+An6xcQr4dAkAs=";
> +
> +  subPackages = [ ];

Probably copy/paste from another Go package, sorry. 😅
