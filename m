From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gprojector: init at 3.0.2
Date: Sat, 15 Jan 2022 04:57:40 +0000
Message-ID: <154932.rc785271598@nixpkgs.nixlore.dev>
In-Reply-To: <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev> <154932.patch.77dfa90e1d66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932#discussion_r785271598
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    categories = "Science;";
> +    extraEntries = "StartupWMClass = gov-nasa-giss-projector-GProjector";
> +  };
> +
> +  buildInputs = [ jre ];
> +  nativeBuildInputs = [ makeWrapper desktopItem ];
> +
> +  phases = [ "installPhase" ];

We are deprecating explicit setting of `phases`, see #28910.
