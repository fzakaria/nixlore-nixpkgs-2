From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parachute: init at 0.9.1
Date: Fri, 22 Jan 2021 09:44:50 +0000
Message-ID: <110430.rc562509659@nixpkgs.nixlore.dev>
In-Reply-To: <110430.rc562508653@nixpkgs.nixlore.dev>
References: <110430@nixpkgs.nixlore.dev> <110430.rc562508653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110430#discussion_r562509659
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/parachute.nix b/pkgs/desktops/plasma-5/3rdparty/kwin/scripts/parachute.nix
> @@ -0,0 +1,37 @@
> [...]
> +    plasmapkg2 --type kwinscript --install ${src} --packageroot $out/share/kwin/scripts
> +    install -Dm644 ${src}/metadata.desktop $out/share/kservices5/Parachute.desktop
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "Look at your windows and desktops from above.";
> +    license = licenses.gpl3;

I believe [gpl3Only](https://github.com/tcorreabr/Parachute/blob/master/LICENSE). I'll update it.
