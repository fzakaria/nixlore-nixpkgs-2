From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.opcua-widgets: init, opcua-client-gui: init
Date: Sun, 21 May 2023 09:52:58 +0000
Message-ID: <227460.rc1199733859@nixpkgs.nixlore.dev>
In-Reply-To: <227460.rc1199732404@nixpkgs.nixlore.dev>
References: <227460@nixpkgs.nixlore.dev> <227460.rc1199732404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227460#discussion_r1199733859
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/opcua-client-gui/default.nix b/pkgs/misc/opcua-client-gui/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "FreeOpcUa";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-0BH1Txr3z4a7iFcsfnovmBUreXMvIX2zpZa8QivQVx8=";
> +  };
> +

Okay allready made the change to my fork so I'm quite sure I won't forget ^^
