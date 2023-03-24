From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Fri, 24 Mar 2023 19:56:05 +0000
Message-ID: <222939.rc1148001704@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1148001704
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +      echo "Running postBuild..."
> +      runHook postBuild
> +    '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    ls /build/source

Presuming this was left in by accident?
