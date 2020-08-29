From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: init at 0.11.0
Date: Sat, 29 Aug 2020 00:08:06 +0000
Message-ID: <96569.rc479580506@nixpkgs.nixlore.dev>
In-Reply-To: <96569.rc479575484@nixpkgs.nixlore.dev>
References: <96569@nixpkgs.nixlore.dev> <96569.rc479575484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96569#discussion_r479580506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/gonic/default.nix b/pkgs/servers/gonic/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +      -dir ${src} \
> +      -outfile ${lib.escapeShellArg (toString ./deps.nix)}
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/sentriz/gonic";
> +    description = "Music streaming server / subsonic server API implementation";
> +    license = lib.licenses.gpl3;

IIRC it would break evaluation of PRs if we enforced it in meta checker.
