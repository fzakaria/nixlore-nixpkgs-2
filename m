From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Fri, 12 Mar 2021 21:40:38 +0000
Message-ID: <116074.rc593466302@nixpkgs.nixlore.dev>
In-Reply-To: <116074.rc593437954@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev> <116074.rc593437954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#discussion_r593466302
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/default.nix b/pkgs/servers/web-apps/discourse/default.nix
> @@ -0,0 +1,167 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.discourse.org/";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ talyz ];
> +    license = licenses.gpl2;

Ah, true. It's `or later`.
