From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Sat, 15 Oct 2022 21:53:42 +0000
Message-ID: <189807.rc996358583@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc985508136@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc985508136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r996358583
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/default.nix b/pkgs/servers/monitoring/uptime-kuma/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +      --replace "/bin/ping" "${iputils}/bin/ping" \
> +    --replace "/sbin/ping" "${iputils}/bin/ping" \
> +    --replace "/sbin/ping6" "${iputils}/bin/ping"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/
> +    cp -r . $out/

Done :)
