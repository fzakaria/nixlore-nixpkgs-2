From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dura: 0.1.0 -> 0.2.0
Date: Sat, 27 Aug 2022 17:47:03 +0000
Message-ID: <188519.rc956607044@nixpkgs.nixlore.dev>
In-Reply-To: <188519.patch.d52885648294@nixpkgs.nixlore.dev>
References: <188519@nixpkgs.nixlore.dev> <188519.patch.d52885648294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188519#discussion_r956607044
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/dura/default.nix b/pkgs/development/tools/misc/dura/default.nix
> @@ -34,7 +40,6 @@ rustPlatform.buildRustPackage rec {
>      '';
>      homepage = "https://github.com/tkellogg/dura";
>      license = licenses.asl20;
> -    platforms = platforms.linux;

Why removing this? How about adding `darwin` platform instead?
