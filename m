From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pomotroid: init at 0.13.0
Date: Thu, 28 Oct 2021 16:16:30 +0000
Message-ID: <143401.rc738551953@nixpkgs.nixlore.dev>
In-Reply-To: <143401.rc738547505@nixpkgs.nixlore.dev>
References: <143401@nixpkgs.nixlore.dev> <143401.rc738547505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143401#discussion_r738551953
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pomotroid/default.nix b/pkgs/applications/misc/pomotroid/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/bin $out/opt/pomotroid $out/share/pomotroid
> +
> +    cp -r ./ $out/opt/pomotroid
> +    mv $out/opt/pomotroid/{locales,resources} $out/share/pomotroid
> +
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/pomotroid \
> +      --add-flags $out/share/pomotroid/resources/app.asar

Solved
