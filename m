From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.48.2
Date: Thu, 03 Dec 2020 15:13:45 +0000
Message-ID: <96368.rc535318694@nixpkgs.nixlore.dev>
In-Reply-To: <96368.rc535003140@nixpkgs.nixlore.dev>
References: <96368@nixpkgs.nixlore.dev> <96368.rc535003140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96368#discussion_r535318694
X-GitHub-Login: bqv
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

I don't feel this is a reasonable complaint.
