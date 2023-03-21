From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeron: init at 1.40.0
Date: Tue, 21 Mar 2023 18:56:49 +0000
Message-ID: <191663.rc1143867405@nixpkgs.nixlore.dev>
In-Reply-To: <191663.rc1142806254@nixpkgs.nixlore.dev>
References: <191663@nixpkgs.nixlore.dev> <191663.rc1142806254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191663#discussion_r1143867405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/aeron/default.nix b/pkgs/servers/aeron/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D --mode=0444 --target-directory="$out/share/java" \

normally not
