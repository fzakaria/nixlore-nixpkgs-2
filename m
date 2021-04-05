From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_viking:_1.8_=E2=86=92_1.9?=
Date: Mon, 05 Apr 2021 18:35:30 +0000
Message-ID: <118618.rc607254500@nixpkgs.nixlore.dev>
In-Reply-To: <118618.patch.93a484f72bf2@nixpkgs.nixlore.dev>
References: <118618@nixpkgs.nixlore.dev> <118618.patch.93a484f72bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118618#discussion_r607254500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/viking/default.nix b/pkgs/applications/misc/viking/default.nix
> @@ -1,60 +1,63 @@
> [...]
> +                "${docbook_xsl}/xml/xsl/docbook/manpages/docbook.xsl"
> +  '';
>  
> -  nativeBuildInputs = [ pkg-config makeWrapper ];
> -  buildInputs = [ intltool gettext gtk2 expat curl gpsd bc file gnome-doc-utils
> -    libexif libxml2 libxslt scrollkeeper docbook_xml_dtd_412 gexiv2
> -  ] ++ lib.optional withMapnik mapnik
> +  nativeBuildInputs = [ docbook_xml_dtd_45 intltool itstool libxslt pkg-config wrapGAppsHook yelp-tools ];

```suggestion
  nativeBuildInputs = [ docbook_xml_dtd_45 docbook_xsl intltool itstool libxslt pkg-config wrapGAppsHook yelp-tools ];
```
