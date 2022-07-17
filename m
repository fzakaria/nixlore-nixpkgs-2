From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rcptt: init at 2.5.3
Date: Sun, 17 Jul 2022 18:48:13 +0000
Message-ID: <181863.rc922881206@nixpkgs.nixlore.dev>
In-Reply-To: <181863.r1041171413@nixpkgs.nixlore.dev>
References: <181863@nixpkgs.nixlore.dev> <181863.r1041171413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181863#discussion_r922881206
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rcptt/default.nix b/pkgs/applications/editors/rcptt/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    name = "RCPTT";
> +    exec = "rcptt";
> +    icon = "rcptt";
> +    comment = "RCP Testing Tool is a project for GUI testing automation of Eclipse-based applications. RCPTT is fully aware about Eclipse Platform's internals, hiding this complexity from end users and allowing QA engineers to create highly reliable UI tests at great pace.";
> +    desktopName = "RCPTT";
> +    genericName = "RCP Testing Tool";
> +    categories = [ "Development" "IDE" "Java"  ];
> +  };

There's no need to put this in a `let` block. Please declare this inside `mkDerivation`.
