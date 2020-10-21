From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: init at 0.3.7
Date: Wed, 21 Oct 2020 11:17:34 +0000
Message-ID: <101244.rc509194276@nixpkgs.nixlore.dev>
In-Reply-To: <101244.patch.2a54c4f95058@nixpkgs.nixlore.dev>
References: <101244@nixpkgs.nixlore.dev> <101244.patch.2a54c4f95058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101244#discussion_r509194276
X-GitHub-Login: SuperSandro2000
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

Can you add a comment why this is necessary? For me this is not logical.
