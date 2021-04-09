From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrangel: 6.4.0 -> 6.8.0
Date: Fri, 09 Apr 2021 09:19:20 +0000
Message-ID: <118886.rc610477887@nixpkgs.nixlore.dev>
In-Reply-To: <118886.patch.f0538c475ac3@nixpkgs.nixlore.dev>
References: <118886@nixpkgs.nixlore.dev> <118886.patch.f0538c475ac3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118886#discussion_r610477887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/librtlsdr/default.nix b/pkgs/development/libraries/librtlsdr/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "librtlsdr";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "librtlsdr";
> +    repo = "librtlsdr";
> +    rev = "v" + version;

I would prefer if we would stick to "v${version}" which is used more often and would make treewide changes around it easier.
