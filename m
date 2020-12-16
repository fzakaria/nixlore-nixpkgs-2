From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-cli: 2.15.1 -> 2.16.0
Date: Wed, 16 Dec 2020 16:25:06 +0000
Message-ID: <106773.rc544437894@nixpkgs.nixlore.dev>
In-Reply-To: <106773.patch.c8d536b8cd4c@nixpkgs.nixlore.dev>
References: <106773@nixpkgs.nixlore.dev> <106773.patch.c8d536b8cd4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106773#discussion_r544437894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/azure-cli/python-packages.nix b/pkgs/tools/admin/azure-cli/python-packages.nix
> @@ -393,12 +394,12 @@ let
> [...]
> -        version = "2.9.2";
> +        version = "3.3.1";
>  
>          src = super.fetchPypi {
>            inherit (oldAttrs) pname;
>            inherit version;
> -          sha256 = "0af25w5mkd6vwns3r6ai1w5ip9xp0ms9s261zzssbpadzdr05hx0";
> +          sha256 = "1ribd1vxq9wwz564mg60dzcy699gng54admihjjkgs9dx95pw5vy";

I would just remove the entire pinning to `cryptography`
