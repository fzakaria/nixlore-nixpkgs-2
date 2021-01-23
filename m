From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst-plugins-good: Add optional qt5Support
Date: Sat, 23 Jan 2021 17:57:54 +0000
Message-ID: <110608.rc563180546@nixpkgs.nixlore.dev>
In-Reply-To: <110608.rc563176622@nixpkgs.nixlore.dev>
References: <110608@nixpkgs.nixlore.dev> <110608.rc563176622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110608#discussion_r563180546
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -102,6 +104,13 @@ stdenv.mkDerivation rec {
>    ] ++ optionals gtkSupport [
>      # for gtksink
>      gtk3
> +  ] ++ optionals qt5Support (with qt5; [

Are there docs on that?
