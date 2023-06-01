From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pot: init at 0.5.0
Date: Thu, 01 Jun 2023 15:51:13 +0000
Message-ID: <232836.rc1213362506@nixpkgs.nixlore.dev>
In-Reply-To: <232836.rc1213029173@nixpkgs.nixlore.dev>
References: <232836@nixpkgs.nixlore.dev> <232836.rc1213029173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232836#discussion_r1213362506
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pot/default.nix b/pkgs/applications/misc/pot/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +        sed -i -E -e 's/"checkedAt":[0-9]+,//g' $f
> +        jq --sort-keys . $f | sponge $f
> +      done
> +    '';
> +
> +    dontFixup = true;
> +    outputHashMode = "recursive";
> +    outputHash = "sha256-GHRgqsTwINEIqhnmcC/TaDrUDSuHXhl66kRy3T/XlT0=";

Looks like this is fixed.
