From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Thu, 31 Dec 2020 11:25:37 +0000
Message-ID: <107405.rc550462541@nixpkgs.nixlore.dev>
In-Reply-To: <107405.rc549069649@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev> <107405.rc549069649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#discussion_r550462541
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -0,0 +1,241 @@
> [...]
> +        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${pname}-${version}"
> +    done
> +  '';
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = "gtk+";
> +      attrPath = "gtk3";

Oh, maybe I should have made it more obvious: I do not plan to invest much/any time into this. I just recalled that GTK4 was a pity to build before the release and wanted to verify that again. Someone else - with an actual interest & motivation - should probably carry this forward in another PR that can be based on this one.
