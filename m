From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk4: init at 4.0.2
Date: Fri, 22 Jan 2021 10:06:48 +0000
Message-ID: <107405.rc562523043@nixpkgs.nixlore.dev>
In-Reply-To: <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
References: <107405@nixpkgs.nixlore.dev> <107405.patch.c54a2e7fd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107405#discussion_r562523043
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -0,0 +1,230 @@
> [...]
> +      wrapProgram $dev/bin/$program \
> +        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share/gsettings-schemas/${pname}-${version}"
> +    done
> +  '';
> +
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = "gtk4";

```suggestion
      packageName = "gtk";
```
