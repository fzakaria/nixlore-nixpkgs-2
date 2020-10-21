From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: init at 0.3.7
Date: Wed, 21 Oct 2020 12:29:34 +0000
Message-ID: <101244.rc509236313@nixpkgs.nixlore.dev>
In-Reply-To: <101244.rc509194276@nixpkgs.nixlore.dev>
References: <101244@nixpkgs.nixlore.dev> <101244.rc509194276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101244#discussion_r509236313
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/nanovna-saver/default.nix b/pkgs/applications/science/electronics/nanovna-saver/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontWrapGApps = true;
> +  dontWrapQtApps = true;
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/NanoVNASaver \
> +      "''${gappsWrapperArgs[@]}" \
> +      "''${qtWrapperArgs[@]}"

Looks fine to me. This is a very common pattern.
