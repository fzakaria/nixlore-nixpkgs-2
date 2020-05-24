From: "masipcat" <masipcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:42:17 +0000
Message-ID: <88767.rc429638110@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429632720@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429632720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429638110
X-GitHub-Login: masipcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    gsound
> +    libgudev
> +    json-glib
> +    vala
> +    gobject-introspection
> +  ];
> +
> +  configurePhase = "meson build --prefix=$out";

Removing 'cmake' in this package seems to work :) I remember trying this in the other ones and failing. I'll try again and report the results
