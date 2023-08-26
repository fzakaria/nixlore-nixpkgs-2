From: "LAURAilway" <LAURAilway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 21:40:54 +0000
Message-ID: <251521.rc1306568791@nixpkgs.nixlore.dev>
In-Reply-To: <251521.rc1306555320@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev> <251521.rc1306555320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521#discussion_r1306568791
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/wakatara/harsh/releases/download/v${version}/harsh_Linux_x86_64.tar.gz";
> +    sha256 = "0ydz8srxyca1g2wrbvskx69s874rksn2nh4rj54s4xvd5pblyiqq";
> +  };
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;

Yes, because I fucked up configuring the unpack phase, they are now active again
