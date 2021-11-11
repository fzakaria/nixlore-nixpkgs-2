From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Thu, 11 Nov 2021 17:29:36 +0000
Message-ID: <137054.rc747690023@nixpkgs.nixlore.dev>
In-Reply-To: <137054.rc706615000@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev> <137054.rc706615000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r747690023
X-GitHub-Login: doyougnu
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

resolved in https://github.com/NixOS/nixpkgs/pull/137054/commits/4fc83a63a26bf90a27bbda523de738bdfb2ce879
