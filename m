From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pop-launcher: init at 1.2.1
Date: Thu, 21 Jul 2022 01:27:51 +0000
Message-ID: <176303.rc926174183@nixpkgs.nixlore.dev>
In-Reply-To: <176303.rc922758341@nixpkgs.nixlore.dev>
References: <176303@nixpkgs.nixlore.dev> <176303.rc922758341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176303#discussion_r926174183
X-GitHub-Login: samhug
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

@SuperSandro2000 I changed it to use the default build phase with a `postInstall` instead of overriding with the upstream build script
