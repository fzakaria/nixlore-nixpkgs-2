From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wiki-js: init at 2.5.191
Date: Sat, 20 Mar 2021 15:41:47 +0000
Message-ID: <116738.rc598126046@nixpkgs.nixlore.dev>
In-Reply-To: <116738.rc596845176@nixpkgs.nixlore.dev>
References: <116738@nixpkgs.nixlore.dev> <116738.rc596845176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116738#discussion_r598126046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  '';
> +
> +  passthru.tests = { inherit (nixosTests) wiki-js; };
> +
> +  meta = with lib; {
> +    homepage = "https://js.wiki/";
> +    description = "A modern and powerful wiki app built on Node.js";
> +    license = licenses.agpl3;

The long term plan is to remove ``licenses.agpl3`` because it is not clear if it is agpl3Only or agpl3Plus. You are right there is no agpl4 but there might be eventually be one or a gpl31. This is more important for agpl21 or less.
