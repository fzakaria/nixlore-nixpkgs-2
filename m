From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hydrus: init at 413
Date: Mon, 19 Oct 2020 15:27:46 +0000
Message-ID: <101034.rc507844841@nixpkgs.nixlore.dev>
In-Reply-To: <101034.rc507835235@nixpkgs.nixlore.dev>
References: <101034@nixpkgs.nixlore.dev> <101034.rc507835235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101034#discussion_r507844841
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    -e TestServer \
> +  '';
> +
> +  extraOutputsToLink = [ "doc" ];
> +
> +  postPatch = ''
> +    sed 's;os\.path\.join(\sHC\.BIN_DIR,.*;"${miniupnpc_2}/bin/upnpc";' \
> +      -i ./hydrus/core/HydrusNATPunch.py

Saw the checks last night and was too tired to update 😛 
More surprised `nixpkgs-fmt` ignored this 🤔
