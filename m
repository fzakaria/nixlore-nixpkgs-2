From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: create desktop item
Date: Fri, 18 Feb 2022 09:26:17 +0000
Message-ID: <160576.rc809816964@nixpkgs.nixlore.dev>
In-Reply-To: <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
References: <160576@nixpkgs.nixlore.dev> <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160576#discussion_r809816964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -42,7 +51,10 @@ stdenv.mkDerivation rec {
>      runHook preInstall
>  
>      install -Dt $out/bin droidcam droidcam-cli
> -    install -D icon2.png $out/share/icons/hicolor/droidcam.png

Why not just keep the `install` command? It will create the directory automatically.
