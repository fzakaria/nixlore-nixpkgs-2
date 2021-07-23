From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef-statusnotifier-plugin: init at 1.6
Date: Fri, 23 Jul 2021 09:39:34 +0000
Message-ID: <130534.rc675433536@nixpkgs.nixlore.dev>
In-Reply-To: <130534.patch.61742fb3d5f3@nixpkgs.nixlore.dev>
References: <130534@nixpkgs.nixlore.dev> <130534.patch.61742fb3d5f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130534#discussion_r675433536
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
> @@ -0,0 +1,37 @@
> [...]
> +    cp build/sni_gtk3.so $out/lib/deadbeef
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "DeaDBeeF StatusNotifier Plugin";
> +    homepage = "https://github.com/vovochka404/deadbeef-statusnotifier-plugin";
> +    license = licenses.gpl3;

Do you know if the license is gpl3Only or gpl3Plus?
