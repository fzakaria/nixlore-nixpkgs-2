From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] windmill: init at 1.60.0
Date: Sat, 14 Jan 2023 21:06:41 +0000
Message-ID: <186810.rc1070419975@nixpkgs.nixlore.dev>
In-Reply-To: <186810@nixpkgs.nixlore.dev>
References: <186810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186810#discussion_r1070419975
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/windmill/ui.nix b/pkgs/servers/windmill/ui.nix
> @@ -0,0 +1,30 @@
> [...]
> +  preBuild = ''
> +    npm run generate-backend-client
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    mv build $out/share/windmill-frontend
> +  '';

Missing meta
