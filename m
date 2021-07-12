From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsrecon: 0.9.1 -> 0.10.1
Date: Mon, 12 Jul 2021 01:44:28 +0000
Message-ID: <129889.rc667574676@nixpkgs.nixlore.dev>
In-Reply-To: <129889.patch.f7fd19220dcb@nixpkgs.nixlore.dev>
References: <129889@nixpkgs.nixlore.dev> <129889.patch.f7fd19220dcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129889#discussion_r667574676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dnsrecon/default.nix b/pkgs/tools/security/dnsrecon/default.nix
> @@ -20,7 +23,7 @@ python3.pkgs.buildPythonApplication rec {
>    postPatch = ''
>      substituteInPlace dnsrecon.py \
>        --replace "namelist.txt" "../share/namelist.txt" \
> -      --replace "0.9.0" "${version}"
> +      --replace "1.0.0" "${version}"

That is not matching anything.
