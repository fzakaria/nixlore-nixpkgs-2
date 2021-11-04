From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zrythm: init at 1.0.0-alpha.26.0.13
Date: Thu, 04 Nov 2021 21:56:00 +0000
Message-ID: <144547.rc743230831@nixpkgs.nixlore.dev>
In-Reply-To: <144547.patch.100670b224c8@nixpkgs.nixlore.dev>
References: <144547@nixpkgs.nixlore.dev> <144547.patch.100670b224c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144547#discussion_r743230831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/zrythm/default.nix b/pkgs/applications/audio/zrythm/default.nix
> @@ -0,0 +1,175 @@
> [...]
> +      --prefix GSETTINGS_SCHEMA_DIR : "$out/share/gsettings-schemas/${pname}-${version}/glib-2.0/schemas/"
> +    )
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.zrythm.org";
> +    description = "highly automated and intuitive digital audio workstation";
> +    maintainers = [ maintainers.tshaynik maintainers.magnetophon ];

```suggestion
    maintainers = with maintainers; [ tshaynik magnetophon ];
```
