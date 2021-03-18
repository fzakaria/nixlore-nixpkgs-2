From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wiki-js: init at 2.5.191
Date: Thu, 18 Mar 2021 13:00:40 +0000
Message-ID: <116738.rc596845176@nixpkgs.nixlore.dev>
In-Reply-To: <116738.patch.47cc45ad77ed@nixpkgs.nixlore.dev>
References: <116738@nixpkgs.nixlore.dev> <116738.patch.47cc45ad77ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116738#discussion_r596845176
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

agpl3Plus or agpl3Only?
