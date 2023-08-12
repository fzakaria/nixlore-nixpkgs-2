From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixd: 1.2.1 -> 1.2.2
Date: Sat, 12 Aug 2023 03:18:45 +0000
Message-ID: <248611.rc1292025727@nixpkgs.nixlore.dev>
In-Reply-To: <248611.patch.7df3af4acd17@nixpkgs.nixlore.dev>
References: <248611@nixpkgs.nixlore.dev> <248611.patch.7df3af4acd17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248611#discussion_r1292025727
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/nixd/default.nix b/pkgs/development/tools/language-servers/nixd/default.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "Nix language server";
>      homepage = "https://github.com/nix-community/nixd";
> +    changelog = "https://github.com/nix-community/nixd/releases/tag/${version}";
>      license = lib.licenses.lgpl3Plus;
>      maintainers = with lib.maintainers; [ inclyc Ruixi-rebirth ];

LGTM, and, would you like to add yourself in this list?
