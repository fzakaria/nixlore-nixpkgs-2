From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: 1.19.2 -> 1.20.0
Date: Tue, 26 Sep 2023 09:30:28 +0000
Message-ID: <252336.rc1336919388@nixpkgs.nixlore.dev>
In-Reply-To: <252336.patch.481c4657d50e@nixpkgs.nixlore.dev>
References: <252336@nixpkgs.nixlore.dev> <252336.patch.481c4657d50e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252336#discussion_r1336919388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/goreleaser/default.nix b/pkgs/tools/misc/goreleaser/default.nix
> @@ -7,16 +7,16 @@
> [...]
> +  version = "1.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "goreleaser";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-T8mLbEJ0fGm+rxwFVHziQyq+JcXC0OrThwyDPxcPHB0=";
> +    sha256 = "iZqX/03+0koxLTbeUOxpQoEita6S/eszB8kMe/NtDcc=";

Please don't cripple hashes
