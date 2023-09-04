From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.three: drop
Date: Mon, 04 Sep 2023 13:10:19 +0000
Message-ID: <252430.rc1314931971@nixpkgs.nixlore.dev>
In-Reply-To: <252430.rc1311806228@nixpkgs.nixlore.dev>
References: <252430@nixpkgs.nixlore.dev> <252430.rc1311806228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252430#discussion_r1314931971
X-GitHub-Login: timokau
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

Instead of me this should probably be the sage team (i.e., mostly @collares and @omasanori nowadays) since I added this for sage. I agree however that it is better to remove it since sage doesn't need it anymore.
