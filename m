From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thiefmd: 0.2.5 -> 0.2.7
Date: Mon, 05 Jun 2023 12:49:25 +0000
Message-ID: <235881.rc1218028406@nixpkgs.nixlore.dev>
In-Reply-To: <235881.rc1218017196@nixpkgs.nixlore.dev>
References: <235881@nixpkgs.nixlore.dev> <235881.rc1218017196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235881#discussion_r1218028406
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thiefmd/default.nix b/pkgs/applications/editors/thiefmd/default.nix
> @@ -1,46 +1,69 @@
> [...]
> -      $out/share/applications/thiefmd.desktop
> -    substituteInPlace $out/share/applications/thiefmd.desktop \
> -      --replace 'Exec=com.github.kmwallio.' Exec=$out/bin/
> -
> -    makeWrapper $out/bin/com.github.kmwallio.thiefmd \
> -      $out/bin/thiefmd \
> -      --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/"
> -  '';

Follow the upstream package name.
