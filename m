From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Thu, 20 May 2021 14:08:29 +0000
Message-ID: <123515.rc636140702@nixpkgs.nixlore.dev>
In-Reply-To: <123515.rc635002379@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev> <123515.rc635002379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#discussion_r636140702
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -2,76 +2,107 @@
> [...]
> -    install -Dm0755 -t $out/share/${pname} {1Password-BrowserSupport,1Password-KeyringHelper}
> +      mkdir -p $out/bin $out/share/1password
> +      cp -a * $out/share/1password
>  
> -    # Desktop file.
> -    install -Dt $out/share/applications resources/${pname}.desktop
> -    substituteInPlace $out/share/applications/${pname}.desktop \
> -      --replace 'Exec=/opt/1Password/${pname}' 'Exec=${pname}'

And done. Sorry about that. Running sway/i3 means I don't see those and I forget the importance.
