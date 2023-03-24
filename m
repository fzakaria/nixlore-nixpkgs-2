From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harmonia: switch to fork
Date: Fri, 24 Mar 2023 23:26:53 +0000
Message-ID: <222728.rc1148141212@nixpkgs.nixlore.dev>
In-Reply-To: <222728.patch.a5c58138cef4@nixpkgs.nixlore.dev>
References: <222728@nixpkgs.nixlore.dev> <222728.patch.a5c58138cef4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222728#discussion_r1148141212
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/harmonia/default.nix b/pkgs/tools/package-management/harmonia/default.nix
> @@ -9,16 +9,16 @@
> [...]
>  rustPlatform.buildRustPackage rec {
>    pname = "harmonia";
> -  version = "0.2.0";
> +  version = "0.6.0";
>  
>    src = fetchFromGitHub {
> -    owner = "helsinki-systems";
> +    owner = "nix-community";

Describe this change on the commit body message
