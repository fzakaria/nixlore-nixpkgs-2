From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nim2: init 2.0.0
Date: Tue, 08 Aug 2023 09:53:35 +0000
Message-ID: <246800.rc1286888075@nixpkgs.nixlore.dev>
In-Reply-To: <246800.patch.1ead66e74dfe@nixpkgs.nixlore.dev>
References: <246800@nixpkgs.nixlore.dev> <246800.patch.1ead66e74dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246800#discussion_r1286888075
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -1,12 +1,25 @@
>  { lib
> +, buildNimPackage
>  , fetchFromGitHub
>  , nimPackages

nimPackages seems no longer used.
