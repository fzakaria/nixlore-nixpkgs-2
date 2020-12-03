From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Thu, 03 Dec 2020 09:30:43 +0000
Message-ID: <96368.rc535003140@nixpkgs.nixlore.dev>
In-Reply-To: <96368.patch.83ad263f8092@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.patch.83ad263f8092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r535003140
X-GitHub-Login: SuperSandro2000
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

The lists of dependencies, including the attribute “buildInputs” should preferably come before lists of dependencies’ “nativeBuildInputs” attribute in the expression.
