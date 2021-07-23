From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef-statusnotifier-plugin: init at 1.6
Date: Fri, 23 Jul 2021 10:05:18 +0000
Message-ID: <130534.rc675453566@nixpkgs.nixlore.dev>
In-Reply-To: <130534.rc675433536@nixpkgs.nixlore.dev>
References: <130534@nixpkgs.nixlore.dev> <130534.rc675433536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130534#discussion_r675453566
X-GitHub-Login: kurnevsky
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

Looks like it's `gpl3Plus`, at least headers mention this: https://github.com/vovochka404/deadbeef-statusnotifier-plugin/blob/c1a8a2d81d40d14a6f34f6b82a5bf154327e0e20/src/sni_timer.c#L12

So changed it to gpl3Plus.
