From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Fri, 29 Jul 2022 18:05:28 +0000
Message-ID: <182618.rc933505848@nixpkgs.nixlore.dev>
In-Reply-To: <182618.rc933482069@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.rc933482069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r933505848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21467,6 +21475,10 @@ with pkgs;
>      stdenv = clangStdenv;
>    };
>  
> +  vte-gtk4 = vte.override {
> +    gtk3 = gtk4;

I switched to passing both and using an extra attribute for control, hopefully, that is better.
