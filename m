From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gprojector: init at 3.0.2
Date: Sun, 16 Jan 2022 15:56:08 +0000
Message-ID: <154932.rc785461182@nixpkgs.nixlore.dev>
In-Reply-To: <154932.rc785340859@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev> <154932.rc785340859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932#discussion_r785461182
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    desktopName = "G.Projector";
> +    comment = meta.description;
> +    categories = "Science;";
> +    extraEntries = "StartupWMClass = gov-nasa-giss-projector-GProjector";
> +  };
> +
> +  buildInputs = [ jre ];
> +  nativeBuildInputs = [ makeWrapper desktopItem ];

I didn't know about copyDesktopItems for far, thanks for the suggestion :)
