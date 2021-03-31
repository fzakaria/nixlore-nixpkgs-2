From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:50:34 +0000
Message-ID: <118172.rc605243591@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.6cb1865eb35f@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.6cb1865eb35f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -24,5 +24,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl2Only;
>      platforms = with platforms; linux ++ freebsd ++ openbsd ++ darwin;
>      maintainers = with maintainers; [ rob relrod ];
> +    changelog = "https://raw.githubusercontent.com/htop-dev/${pname}/${version}/ChangeLog";

Please link github.com.
