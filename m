From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonelib-metal: init at 1.1.0
Date: Mon, 28 Mar 2022 15:12:08 +0000
Message-ID: <165207.rc836543465@nixpkgs.nixlore.dev>
In-Reply-To: <165207.rc832824464@nixpkgs.nixlore.dev>
References: <165207@nixpkgs.nixlore.dev> <165207.rc832824464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165207#discussion_r836543465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-metal/default.nix b/pkgs/applications/audio/tonelib-metal/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tonelib-metal";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://www.tonelib.net/download/220218/ToneLib-Metal-amd64.deb";

The problem is that we can't auto update the download links and they could get out of sync if you are not careful.
