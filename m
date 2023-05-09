From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnote: init at v44.0
Date: Tue, 09 May 2023 13:00:56 +0000
Message-ID: <230423.rc1188562655@nixpkgs.nixlore.dev>
In-Reply-To: <230423.patch.35a021de20f5@nixpkgs.nixlore.dev>
References: <230423@nixpkgs.nixlore.dev> <230423.patch.35a021de20f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230423#discussion_r1188562655
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnote/default.nix b/pkgs/applications/office/gnote/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    hash = "sha256-bC50M87fwxhETsUZSi0zFrEIwZt8aUAMWeHi8Bj6z/g=";
> +  };
> +
> +  buildInputs = [
> +    glib
> +  ];
> +
> +  nativeBuildInputs = [

```
  nativeBuildInputs = [
    desktop-file-utils
    docbook_xsl
    gettext
    itstool
    meson
    ninja
    pkg-config
    wrapGAppsHook
  ];

  buildInputs = [
    libxml2
    libxslt
    libuuid
    libsecret
    gtkmm3
    gspell
  ];
```
