From: "IslandUsurper" <IslandUsurper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Thu, 03 Dec 2020 15:01:03 +0000
Message-ID: <96368.rc535308208@nixpkgs.nixlore.dev>
In-Reply-To: <96368.rc535003140@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.rc535003140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r535308208
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/lbry/default.nix b/pkgs/applications/video/lbry/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  ] + ":${atomEnv.libPath}";
> +
> +  buildInputs = [
> +    ffmpeg
> +    gtk3
> +  ];
> +
> +  nativeBuildInputs = [ dpkg makeWrapper ];

I don't think I know what you're asking for. Do you mean put `rpath` below `nativeBuildInputs`, or maybe also put the packages used in `rpath` in `buildInputs`?
