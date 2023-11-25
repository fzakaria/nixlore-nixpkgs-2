From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] bambu-studio: init at 01.06.02.04
Date: Sat, 25 Nov 2023 16:48:35 +0000
Message-ID: <206495.rc1405169682@nixpkgs.nixlore.dev>
In-Reply-To: <206495.patch.be7cc9880fba@nixpkgs.nixlore.dev>
References: <206495@nixpkgs.nixlore.dev> <206495.patch.be7cc9880fba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206495#discussion_r1405169682
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34698,6 +34698,18 @@ with pkgs;
> [...]
> +    inherit (gst_all_1) gstreamer gst-plugins-base gst-plugins-bad;
> +
> +    glew = glew-egl;
> +
> +    wxGTK31 = wxGTK31.override {
> +      withCurl = true;
> +      withPrivateFonts = true;
> +      withWebKit = true;

With `wxGTK32` `withWebKit=true;` will be default from now on

https://github.com/NixOS/nixpkgs/pull/268348/files
