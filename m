From: "TheZombie1999" <TheZombie1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upscayl: init at 2.0.1
Date: Sat, 01 Apr 2023 16:49:12 +0000
Message-ID: <192465.rc1155142075@nixpkgs.nixlore.dev>
In-Reply-To: <192465.rc1154956138@nixpkgs.nixlore.dev>
References: <192465@nixpkgs.nixlore.dev> <192465.rc1154956138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192465#discussion_r1155142075
X-GitHub-Login: TheZombie1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/upscayl/default.nix b/pkgs/applications/video/upscayl/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +in
> +appimageTools.wrapType2 rec {
> +  inherit pname version src;
> +
> +  name = pname;
> +

This is required so that the executable name is upscayl and not upscayl-2.0.1
