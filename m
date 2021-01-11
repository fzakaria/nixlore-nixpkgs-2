From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.2 -> 2.3.1
Date: Mon, 11 Jan 2021 18:21:33 +0000
Message-ID: <103844.rc555249670@nixpkgs.nixlore.dev>
In-Reply-To: <103844.patch.9fd6ee224a16@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev> <103844.patch.9fd6ee224a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844#discussion_r555249670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/default.nix b/pkgs/applications/networking/onionshare/default.nix
> @@ -51,63 +55,70 @@ let
> [...]
> +
>      buildInputs = [
>        tor
>        obfs4
>      ];
>  
> +    checkInputs = [
> +      pytest

Please use pytestCheckHook.
