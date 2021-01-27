From: "ccellado" <ccellado@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yams: init at 0.7.3
Date: Wed, 27 Jan 2021 09:04:50 +0000
Message-ID: <110887.rc565136043@nixpkgs.nixlore.dev>
In-Reply-To: <110887.rc564872724@nixpkgs.nixlore.dev>
References: <110887@nixpkgs.nixlore.dev> <110887.rc564872724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110887#discussion_r565136043
X-GitHub-Login: ccellado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/yams/default.nix b/pkgs/applications/audio/yams/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/Berulacks/yams";
> +    description = "Last.FM scrobbler for MPD";
> +    license = licenses.gpl3;

Oh, its relatively new. gpl3Only then.
