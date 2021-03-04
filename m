From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: init at 1.5.12
Date: Thu, 04 Mar 2021 03:02:54 +0000
Message-ID: <113620.rc587021342@nixpkgs.nixlore.dev>
In-Reply-To: <113620.patch.c026da405631@nixpkgs.nixlore.dev>
References: <113620@nixpkgs.nixlore.dev> <113620.patch.c026da405631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113620#discussion_r587021342
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +               --replace systemd-inhibit ${systemd}/bin/systemd-inhibit \
> +               --replace sleep ${coreutils}/bin/sleep
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple, configuration-driven backup software for servers and workstations";
> +    homepage = "https://torsion.org/borgmatic/";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
