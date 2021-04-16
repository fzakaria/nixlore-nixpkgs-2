From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mx-puppet-discord: init at 2021-01-22
Date: Fri, 16 Apr 2021 01:01:40 +0000
Message-ID: <119510.rc614488132@nixpkgs.nixlore.dev>
In-Reply-To: <119510.rc614160889@nixpkgs.nixlore.dev>
References: <119510@nixpkgs.nixlore.dev> <119510.rc614160889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119510#discussion_r614488132
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mx-puppet-discord/default.nix b/pkgs/servers/mx-puppet-discord/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pkgs nodejs;
> +    inherit (stdenv.hostPlatform) system;
> +  };
> +
> +in nodePackages.package.override {
> +  inherit src;
> +  nativeBuildInputs = with pkgs; [ pkgs.nodePackages.node-pre-gyp pkgconfig ];
> +  buildInputs = with pkgs; [ libjpeg pixman cairo pango ];

oops, what was I thinking.
