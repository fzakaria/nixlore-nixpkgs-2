From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianoteq.{stage-trial,standard-trial,stage-6,stage-7}: init at 7.3.0
Date: Wed, 30 Jun 2021 22:07:27 +0000
Message-ID: <91254.rc661842413@nixpkgs.nixlore.dev>
In-Reply-To: <91254.rc661831150@nixpkgs.nixlore.dev>
References: <91254@nixpkgs.nixlore.dev> <91254.rc661831150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91254#discussion_r661842413
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pianoteq/default.nix b/pkgs/applications/audio/pianoteq/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +        makeWrapper
> +      ];
> +
> +      buildInputs = [
> +        stdenv.cc.cc.lib
> +        xorg.libX11      # libX11.so.6
> +        xorg.libXext     # libXext.so.6
> +        alsaLib          # libasound.so.2

applied in d040aff89639da4383473cb7afdd3e98d579b164
