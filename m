From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vr-video-player and openvr init
Date: Mon, 11 Apr 2022 23:38:53 +0000
Message-ID: <95627.rc847821240@nixpkgs.nixlore.dev>
In-Reply-To: <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
References: <95627@nixpkgs.nixlore.dev> <95627.patch.4f4acd353bf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95627#discussion_r847821240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vr-video-player/default.nix b/pkgs/applications/video/vr-video-player/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://repo.dec05eba.com/vr-video-player";
> +    rev = "e6e1d14c01150872fea9198328d862127b4896b6";
> +    sha256 = "sha256-gkpncA/r/Vw/OZrqBWxyJw1y96OhTGVgtcj0+g0dTCc=";
> +  };
> +
> +  nativeBuildInputs = [

Please correctly split nativeBuildInputs and buildInputs.
