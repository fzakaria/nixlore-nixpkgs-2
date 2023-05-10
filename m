From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 18:05:27 +0000
Message-ID: <230832.rc1190244719@nixpkgs.nixlore.dev>
In-Reply-To: <230832.patch.cc63d32a0d03@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev> <230832.patch.cc63d32a0d03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#discussion_r1190244719
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -22,10 +22,10 @@ stdenv.mkDerivation rec {
> [...]
>                        --auto-install \
>                        --no-root-check \
> -                      --accept-EULA 2020-05-05 \
> +                      --accept-EULA 2021-10-13 \
>                        $out
>      echo "licensingMode = localValidator" >> $out/houdini/Licensing.opt
> -  '';
> +  '';  # last localValidator line does not seem to do anything any more. not sure, official docs do not say anything about it

Please write the comment on that line
