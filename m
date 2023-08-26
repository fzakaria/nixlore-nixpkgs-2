From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 19:12:11 +0000
Message-ID: <251521.rc1306555291@nixpkgs.nixlore.dev>
In-Reply-To: <251521.patch.ce2e1dbc8cf6@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev> <251521.patch.ce2e1dbc8cf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521#discussion_r1306555291
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    tar -xf ${src} -C ./

This could probably be handled by `unpackPhase`
