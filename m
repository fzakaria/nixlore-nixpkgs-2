From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] free42: add desktop item
Date: Mon, 05 Apr 2021 12:36:19 +0000
Message-ID: <118468.rc607065713@nixpkgs.nixlore.dev>
In-Reply-To: <118468.rc606873382@nixpkgs.nixlore.dev>
References: <118468@nixpkgs.nixlore.dev> <118468.rc606873382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118468#discussion_r607065713
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/free42/default.nix b/pkgs/applications/misc/free42/default.nix
> @@ -49,6 +61,7 @@ stdenv.mkDerivation rec {
>      install -m644 gtk/README $out/share/doc/${pname}/README-GTK
>      install -m644 README $out/share/doc/${pname}/README
>  
> +    install -m644 $desktopItem/share/applications/com.thomasokken.free42.desktop $out/share/applications

Ah I didn't know there was a hook for that. It should be fixed now.
