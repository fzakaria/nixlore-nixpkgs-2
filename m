From: "zombiezen" <zombiezen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2l: init at 1.3.0
Date: Sat, 14 Jan 2023 03:35:58 +0000
Message-ID: <210442.rc1070209264@nixpkgs.nixlore.dev>
In-Reply-To: <210442.rc1069160799@nixpkgs.nixlore.dev>
References: <210442@nixpkgs.nixlore.dev> <210442.rc1069160799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210442#discussion_r1070209264
X-GitHub-Login: zombiezen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oauth2l/default.nix b/pkgs/tools/networking/oauth2l/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +let
> +  version = "1.3.0";
> +in
> +
> +buildGoModule {
> +  pname = "oauth2l";
> +  inherit version;

Done.
