From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidgi: init at 0.9.6
Date: Mon, 24 Jun 2024 20:41:38 +0000
Message-ID: <247713.rc1651587531@nixpkgs.nixlore.dev>
In-Reply-To: <247713.rc1651578153@nixpkgs.nixlore.dev>
References: <247713@nixpkgs.nixlore.dev> <247713.rc1651578153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247713#discussion_r1651587531
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidgi/package.nix b/pkgs/by-name/ti/tidgi/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  sourceRoot = ".";
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/Applications
> +    cp -r *.app $out/Applications

I don't think it would matter, useless the argument (in this case the directory path) contains space, but oh well, this is darwin.
