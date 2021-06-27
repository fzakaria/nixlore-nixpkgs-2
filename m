From: "sei40kr" <sei40kr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.material-shell: 12 -> 40.a
Date: Sun, 27 Jun 2021 05:31:19 +0000
Message-ID: <125975.rc659265383@nixpkgs.nixlore.dev>
In-Reply-To: <125975.patch.a7dd7bf5ccd6@nixpkgs.nixlore.dev>
References: <125975@nixpkgs.nixlore.dev> <125975.patch.a7dd7bf5ccd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125975#discussion_r659265383
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/material-shell/default.nix b/pkgs/desktops/gnome/extensions/material-shell/default.nix
> @@ -1,25 +1,42 @@
> [...]
>  
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out/share/gnome-shell/extensions/${uuid}
> -    cp -r * $out/share/gnome-shell/extensions/${uuid}/
> +    cp -r dist/* $out/share/gnome-shell/extensions/${uuid}/
>      runHook postInstall
>    '';

```nix
    license = licenses.mit;
```

Though not related to this PR, just FYI, mateial-shell is GPL-3.0 license.
https://github.com/material-shell/material-shell
