From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 24 Jun 2023 09:13:33 +0000
Message-ID: <239389.rc1240653077@nixpkgs.nixlore.dev>
In-Reply-To: <239389.rc1240545246@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev> <239389.rc1240545246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#discussion_r1240653077
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -65,15 +39,18 @@ in mkDerivation {
> [...]
>      # remove empty scripts
>      rm "$out/share/sddm/scripts/Xsetup" "$out/share/sddm/scripts/Xstop"
> +
>      for f in $out/share/sddm/themes/**/theme.conf ; do
> -      substituteInPlace $f \
> -        --replace 'background=' "background=$(dirname $f)/"
> +     substituteInPlace $f \
> +       --replace 'background=' "background=$(dirname $f)/"

Yes.
