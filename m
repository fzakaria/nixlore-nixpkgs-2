From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rot8: init at 0.1.5
Date: Sun, 03 Sep 2023 20:55:56 +0000
Message-ID: <253177.rc1314315515@nixpkgs.nixlore.dev>
In-Reply-To: <253177.patch.f07ef496bc46@nixpkgs.nixlore.dev>
References: <253177@nixpkgs.nixlore.dev> <253177.patch.f07ef496bc46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253177#discussion_r1314315515
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rot8/default.nix b/pkgs/tools/misc/rot8/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  cargoSha256 = "sha256-Zz3RK79pMBn9JcpOVHf8vrvQzOJuV7anm136HcTBhJE=";
> +
> +  meta = with lib; {
> +    description = "screen rotation daemon for X11 and sway";
> +    homepage = "https://github.com/efernau/rot8";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.smona ];

please set `meta.platforms` and `meta.mainProgram`
