From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Wed, 21 Jun 2023 13:00:21 +0000
Message-ID: <237651.rc1236963510@nixpkgs.nixlore.dev>
In-Reply-To: <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1236963510
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    owner = "Vhati";
> +    repo = "Slipstream-Mod-Manager";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-F+o94Oh9qxVdfgwdmyOv+WZl1BjQuzhQWaVrAgScgIU=";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  buildInputs = [ (maven.override { inherit jdk; }) ];

`maven` should go to `nativeBuildInputs`.
