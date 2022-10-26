From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartgithg: fix execution on nixos
Date: Wed, 26 Oct 2022 23:17:57 +0000
Message-ID: <197927.rc1006265591@nixpkgs.nixlore.dev>
In-Reply-To: <197927.patch.1e8caec4164a@nixpkgs.nixlore.dev>
References: <197927@nixpkgs.nixlore.dev> <197927.patch.1e8caec4164a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197927#discussion_r1006265591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
> @@ -34,7 +34,11 @@ stdenv.mkDerivation rec {
>        --prefix JRE_HOME : ${jre} \
>        --prefix JAVA_HOME : ${jre} \
>        --prefix SMARTGITHG_JAVA_HOME : ${jre} \
> -    ) \
> +    )
> +

```suggestion

```
