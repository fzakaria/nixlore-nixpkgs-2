From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.three: drop
Date: Thu, 31 Aug 2023 15:24:31 +0000
Message-ID: <252430.rc1311806228@nixpkgs.nixlore.dev>
In-Reply-To: <252430@nixpkgs.nixlore.dev>
References: <252430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252430#discussion_r1311806228
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/threejs/default.nix b/pkgs/development/libraries/threejs/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  npmDepsHash = "sha256-1rJkDEwOJCc51OnX4v1pJw7WsunD3ud7UUSs7EC3uck=";
> +
> +  meta = with lib; {
> +    description = "General purpose JavaScript 3D library";
> +    homepage = "https://threejs.org";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ timokau ];

Can you give a reference for this?
