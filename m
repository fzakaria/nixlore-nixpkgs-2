From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-language-server: init at 1.0.2-next.0
Date: Mon, 05 Dec 2022 00:31:46 +0000
Message-ID: <204524.rc1039060238@nixpkgs.nixlore.dev>
In-Reply-To: <204524.rc1039059707@nixpkgs.nixlore.dev>
References: <204524@nixpkgs.nixlore.dev> <204524.rc1039059707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204524#discussion_r1039060238
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-language-server/default.nix b/pkgs/development/tools/ansible-language-server/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  npmDepsHash = "sha256-8FP6hF85w1Zbhiwi2V350ZWFAykAfvsXRGL8bvGk1XE=";
> +  npmBuildScript = "compile";
> +
> +  postPatch = ''
> +    sed -i '/"prepare"/d' package.json
> +    sed -i '/"prepack"/d' package.json

Feel free to propose something.
