From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Sat, 11 Sep 2021 13:43:57 +0000
Message-ID: <137054.rc706615000@nixpkgs.nixlore.dev>
In-Reply-To: <137054.r751919900@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev> <137054.r751919900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r706615000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dyalog/default.nix b/pkgs/development/interpreters/dyalog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +                 --set-rpath "$out/lib:${dyalogLibPath}" \
> +                 $bin || true
> +      done
> +
> +      # set a compatible TERM variable, otherwise redrawing is broken
> +      wrapProgram $out/dyalog \
> +                  --set TERM xterm \
> +                  --set SESSION_FILE $out/default.dse

Please move this away from /.
