From: "dotemup" <dotemup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaac: init at 1.0-beta182
Date: Fri, 14 Jul 2023 02:26:26 +0000
Message-ID: <242764.rc1263223927@nixpkgs.nixlore.dev>
In-Reply-To: <242764.rc1263061317@nixpkgs.nixlore.dev>
References: <242764@nixpkgs.nixlore.dev> <242764.rc1263061317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242764#discussion_r1263223927
X-GitHub-Login: dotemup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/yaac/default.nix b/pkgs/applications/radio/yaac/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # TODO: Make Desktop Icon
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out

Updated in latest.
