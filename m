From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.karton-dashboard: init at 1.1.0
Date: Thu, 15 Apr 2021 16:18:36 +0000
Message-ID: <119214.rc614211120@nixpkgs.nixlore.dev>
In-Reply-To: <119214.rc611684771@nixpkgs.nixlore.dev>
References: <119214@nixpkgs.nixlore.dev> <119214.rc611684771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119214#discussion_r614211120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-dashboard/default.nix b/pkgs/development/python-modules/karton-dashboard/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace requirements.txt \
> +      --replace "Flask==1.1.1" "Flask" \
> +      --replace "karton-core==4.1.0" "karton-core"
> +  '';
> +
> +  # Project has no tests. pythonImportsCheck requires MinIO configuration
> +  doCheck = false;

Oh, skipped that. Can you resolve the merge conflict?
