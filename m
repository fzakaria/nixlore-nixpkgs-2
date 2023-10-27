From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] segger-jlink: init at 794a, nrfconnect: init at 4.3.0, nrf-command-line-tools: init at 10.23.2
Date: Fri, 27 Oct 2023 21:19:14 +0000
Message-ID: <255185.rc1375053185@nixpkgs.nixlore.dev>
In-Reply-To: <255185.rc1349759739@nixpkgs.nixlore.dev>
References: <255185@nixpkgs.nixlore.dev> <255185.rc1349759739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255185#discussion_r1375053185
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/nrf-command-line-tools/default.nix b/pkgs/development/tools/misc/nrf-command-line-tools/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    rm -rf ./python
> +    mkdir -p $out
> +    cp -r * $out
> +
> +    chmod +x $out/lib/*

Hm, I don't know why that is in there. Good catch, I removed it.
