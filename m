From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Wed, 08 Mar 2023 22:15:48 +0000
Message-ID: <206817.rc1130122175@nixpkgs.nixlore.dev>
In-Reply-To: <206817.patch.6f7320ac806b@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.patch.6f7320ac806b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1130122175
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +      done
> +      install -Dt $out/share/applications flatpak/icons/io.geph.GephGui.desktop
> +      sed -i -e '/StartupWMClass/s/=.*/=gephgui-wry/' $out/share/applications/io.geph.GephGui.desktop
> +    '';
> +
> +    meta = geph-meta // {
> +      mainProgram = "gephgui-wry";
> +      license = with lib.licenses; [ unfree ];

Can we be a bit more specific which unfree license or is it custom?
