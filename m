From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dwz: init at 0.14
Date: Sun, 29 Aug 2021 20:37:35 +0000
Message-ID: <136078.rc698067574@nixpkgs.nixlore.dev>
In-Reply-To: <136078.rc697985830@nixpkgs.nixlore.dev>
References: <136078@nixpkgs.nixlore.dev> <136078.rc697985830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136078#discussion_r698067574
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dwz/default.nix b/pkgs/development/tools/misc/dwz/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/bin"
> +    cp dwz "$out/bin"
> +
> +    runHook postInstall
> +  '';

Hmm, this should solve the [man page issue](https://github.com/NixOS/nixpkgs/pull/136078#pullrequestreview-741149817).
