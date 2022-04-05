From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brmodelo: init at 3.31
Date: Tue, 05 Apr 2022 13:00:23 +0000
Message-ID: <161706.rc842756735@nixpkgs.nixlore.dev>
In-Reply-To: <161706.patch.77cb84ef5504@nixpkgs.nixlore.dev>
References: <161706@nixpkgs.nixlore.dev> <161706.patch.77cb84ef5504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161706#discussion_r842756735
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/engineering/brmodelo/default.nix b/pkgs/applications/science/engineering/brmodelo/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +       --prefix _JAVA_OPTIONS : "-Dawt.useSystemAAFontSettings=on" \
> +       --add-flags "-jar $out/share/java/brModelo.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  postInstall = ''
> +    cp -rv ${./icons} $out/share/icons

Can we fetch those instead of vendor them?
