From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slweb: init at 0.5
Date: Fri, 09 Dec 2022 16:14:09 +0000
Message-ID: <205314.rc1044609583@nixpkgs.nixlore.dev>
In-Reply-To: <205314.rc1044562284@nixpkgs.nixlore.dev>
References: <205314@nixpkgs.nixlore.dev> <205314.rc1044562284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205314#discussion_r1044609583
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/slweb/default.nix b/pkgs/applications/misc/slweb/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, redo-apenwarr
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "slweb";
> +  version = "0.5";
> +
> +  src = fetchgit {

Oh ! I didn't know about this ! Done :)
