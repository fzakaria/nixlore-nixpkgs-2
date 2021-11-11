From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fiji: init at 20201104-1356
Date: Thu, 11 Nov 2021 13:07:04 +0000
Message-ID: <145027.rc747483825@nixpkgs.nixlore.dev>
In-Reply-To: <145027.patch.7b25314c0aec@nixpkgs.nixlore.dev>
References: <145027@nixpkgs.nixlore.dev> <145027.patch.7b25314c0aec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145027#discussion_r747483825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/fiji/default.nix b/pkgs/applications/graphics/fiji/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +}:
> +let
> +  pname = "fiji";
> +  version = "20201104-1356";
> +
> +  niceName = "Fiji Is Just ImageJ";
> +
> +  desktopItem = makeDesktopItem {

Please inline deskopItem.
