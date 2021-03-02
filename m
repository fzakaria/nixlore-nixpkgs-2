From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vms-empire: 1.15 -> 1.16
Date: Tue, 02 Mar 2021 16:12:37 +0000
Message-ID: <114789.rc585701883@nixpkgs.nixlore.dev>
In-Reply-To: <114789.patch.1577d16fb872@nixpkgs.nixlore.dev>
References: <114789@nixpkgs.nixlore.dev> <114789.patch.1577d16fb872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114789#discussion_r585701883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/vms-empire/default.nix b/pkgs/games/vms-empire/default.nix
> @@ -1,26 +1,55 @@
> [...]
> +               ${placeholder "out"}/share/appdata
> +
> +    install vms-empire ${placeholder "out"}/bin/
> +    install vms-empire.html ${placeholder "out"}/share/doc/${pname}/
> +  	install -T empire.6 ${placeholder "out"}/share/man/man6/vms-empire.6
> +  	install vms-empire.desktop ${placeholder "out"}/share/applications/
> +  	install vms-empire.png ${placeholder "out"}/share/icons/hicolor/48x48/apps/
> +  	install vms-empire.xml ${placeholder "out"}/share/appdata/

```suggestion
    install -T empire.6 ${placeholder "out"}/share/man/man6/vms-empire.6
    install vms-empire.desktop ${placeholder "out"}/share/applications/
    install vms-empire.png ${placeholder "out"}/share/icons/hicolor/48x48/apps/
    install vms-empire.xml ${placeholder "out"}/share/appdata/
```

Also please install man pages with installManPage.
