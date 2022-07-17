From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Sun, 17 Jul 2022 08:54:46 +0000
Message-ID: <176303.rc922798760@nixpkgs.nixlore.dev>
In-Reply-To: <176303.rc922758341@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev> <176303.rc922758341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#discussion_r922798760
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pop-launcher/default.nix b/pkgs/applications/misc/pop-launcher/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  '';
> +
> +  cargoSha256 = "sha256-cTvrq0fH057UIx/O9u8zHMsg+psMGg1q9klV5OMxtok=";
> +
> +  nativeBuildInputs = [ just ];
> +
> +  buildPhase = ''
> +    just

It doesn't appear to. But it also isn't really meant as a replacement for a build tool, since it's more of a command runner.
