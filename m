From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Sun, 17 Jul 2022 01:55:59 +0000
Message-ID: <176303.rc922758341@nixpkgs.nixlore.dev>
In-Reply-To: <176303.patch.b254f540ff26@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev> <176303.patch.b254f540ff26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#discussion_r922758341
X-GitHub-Login: SuperSandro2000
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

Does just support -j (jobs) or a similar flag like make does?
