From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Sat, 26 Aug 2023 19:02:40 +0000
Message-ID: <247042.rc1306554401@nixpkgs.nixlore.dev>
In-Reply-To: <247042.patch.9a1b7da56973@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.patch.9a1b7da56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1306554401
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      # ENV VARS
> +      SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
> +
> +      # from the URL that the POST happens to, see browser console
> +      DOWNLOADID = "fecacc0f9b2f4c2e8bf2863e9e26c8e1";
> +      # from the URL the download page where you click the "only download" button is at
> +      REFERID = "052d944af6744608b27da496dfc4396d";
> +      SITEURL = "https://www.blackmagicdesign.com/api/register/us/download/${DOWNLOADID}";

this feels horrible to update and writing a update script is probably too much work if updates only occur in frequently.
