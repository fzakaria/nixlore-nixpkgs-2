From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Mon, 11 Jan 2021 16:14:46 +0000
Message-ID: <106052.rc555166514@nixpkgs.nixlore.dev>
In-Reply-To: <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r555166514
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +     install -Dm644 "lib/tlclient/EULA.txt" "$out/share/licenses/tlclient/EULA.txt"
> +     install -m644 "lib/tlclient/open_source_licenses.txt" "$out/share/licenses/tlclient/open_source_licenses.txt"
> +     cp -R lib "$out/"

This seems misindented.
