From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: fix crash opening file selector
Date: Wed, 28 Sep 2022 19:08:50 +0000
Message-ID: <192370.rc982771246@nixpkgs.nixlore.dev>
In-Reply-To: <192370.patch.4aaa0a81f6a8@nixpkgs.nixlore.dev>
References: <192370@nixpkgs.nixlore.dev> <192370.patch.4aaa0a81f6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192370#discussion_r982771246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/beta.nix b/pkgs/applications/misc/1password-gui/beta.nix
> @@ -58,7 +59,8 @@ in stdenv.mkDerivation rec {
>          sha256 = "0vqrcwn5y350g91w3kh8n43gw21kck1cwim92dw9i0xxxch91hrg";
>        };
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  nativeBuildInputs = [ makeWrapper wrapGAppsHook ];

Isn't this now double wrapping?
