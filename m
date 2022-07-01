From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Fri, 01 Jul 2022 21:00:58 +0000
Message-ID: <176303.rc912248320@nixpkgs.nixlore.dev>
In-Reply-To: <176303.rc912198805@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev> <176303.rc912198805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#discussion_r912248320
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pop-launcher/default.nix b/pkgs/applications/misc/pop-launcher/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  '';
> +
> +  cargoSha256 = "sha256-cTvrq0fH057UIx/O9u8zHMsg+psMGg1q9klV5OMxtok=";
> +
> +  nativeBuildInputs = [ just ];
> +
> +  buildPhase = "just";
> +  installPhase = "just base_dir=$out/ install";

> Do we have thread support like makes -j?

As far as I can tell, that isn't supported yet (See: https://github.com/casey/just/issues/626)
