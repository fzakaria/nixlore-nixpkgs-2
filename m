From: "penalty1083" <penalty1083@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geph: init at 4.7.8
Date: Thu, 09 Feb 2023 10:49:01 +0000
Message-ID: <206817.rc1101280653@nixpkgs.nixlore.dev>
In-Reply-To: <206817.rc1081437821@nixpkgs.nixlore.dev>
References: <206817@nixpkgs.nixlore.dev> <206817.rc1081437821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206817#discussion_r1101280653
X-GitHub-Login: penalty1083
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/geph/default.nix b/pkgs/applications/networking/geph/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +        ln -s ${gephgui}/dist ./gephgui
> +      '';
> +    };
> +
> +    dontPatch = true;
> +    dontConfigure = true;
> +    dontBuild = true;
> +    dontFixup = true;

Done.
