From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pegasus-frontend: init at 0-unstable-2023-05-22
Date: Sun, 18 Jun 2023 17:40:20 +0000
Message-ID: <238453.rc1233347663@nixpkgs.nixlore.dev>
In-Reply-To: <238453.patch.356e05651ad2@nixpkgs.nixlore.dev>
References: <238453@nixpkgs.nixlore.dev> <238453.patch.356e05651ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238453#discussion_r1233347663
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/pegasus-frontend/default.nix b/pkgs/games/pegasus-frontend/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    owner = "mmatyas";
> +    repo = "pegasus-frontend";
> +    rev = "6421d7a75d29a82ea06008e4a08ec14e074430d9";
> +    sha256 = "sha256-mwJm+3zMP4alcis7OFQUcH3eXlRTZhoZYtxKrvCQGc8=";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake wrapQtAppsHook ];

Also might want to have one dependency per line for consistency and cleaner diffs in future.
