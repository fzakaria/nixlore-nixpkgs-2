From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Sun, 07 Nov 2021 15:00:56 +0000
Message-ID: <136537.rc744271313@nixpkgs.nixlore.dev>
In-Reply-To: <136537.patch.12e9ffc2db66@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev> <136537.patch.12e9ffc2db66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#discussion_r744271313
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/calls/default.nix b/pkgs/applications/networking/calls/default.nix
> @@ -62,11 +64,17 @@ stdenv.mkDerivation rec {
> [...]
> +    gst_all_1.gst-plugins-good
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
>      feedbackd
>      callaudiod
>      gtk3
>      libpeas
>      libgdata # required by some dependency transitively

Which one?
