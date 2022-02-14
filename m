From: "tournemire" <tournemire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dino: 0.2.2 -> 0.3.0
Date: Mon, 14 Feb 2022 17:52:01 +0000
Message-ID: <159859.rc806098314@nixpkgs.nixlore.dev>
In-Reply-To: <159859.rc805400607@nixpkgs.nixlore.dev>
References: <159859@nixpkgs.nixlore.dev> <159859.rc805400607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159859#discussion_r806098314
X-GitHub-Login: tournemire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
> @@ -56,6 +57,13 @@ stdenv.mkDerivation rec {
> [...]
>      librsvg
> +    gspell
> +    srtp
> +    libnice
> +    gnutls
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good

Thank you. As I don't have a test setup myself, I'm going to rely on your input for this.
