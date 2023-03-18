From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: assorted KDE-related updates and cleanups
Date: Sat, 18 Mar 2023 16:58:09 +0000
Message-ID: <221839.rc1141056819@nixpkgs.nixlore.dev>
In-Reply-To: <221839.patch.27e7233eba4e@nixpkgs.nixlore.dev>
References: <221839@nixpkgs.nixlore.dev> <221839.patch.27e7233eba4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221839#discussion_r1141056819
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kirigami-addons/default.nix b/pkgs/development/libraries/kirigami-addons/default.nix
> @@ -12,14 +12,14 @@
>  
>  mkDerivation rec {
>    pname = "kirigami-addons";
> -  version = "0.6";
> +  version = "0.7.2";

Apps using kirigami-addons should also be ran, as in my experience it's possible that non-backward compatible changes be introduced that only show up at runtime.
