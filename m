From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastfetch: 1.12.2 -> 2.0.0, yyjson: init at 0.7.0
Date: Sat, 19 Aug 2023 01:42:02 +0000
Message-ID: <249428.rc1298987475@nixpkgs.nixlore.dev>
In-Reply-To: <249428.rc1295692410@nixpkgs.nixlore.dev>
References: <249428@nixpkgs.nixlore.dev> <249428.rc1295692410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249428#discussion_r1298987475
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yyjson/default.nix b/pkgs/development/libraries/yyjson/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  meta = with lib; {
> +    description = "The fastest JSON library in C";
> +    homepage = "https://github.com/ibireme/yyjson";

this is a bad practice indeed. Nixpkgs should not rely on "macro expansion".
