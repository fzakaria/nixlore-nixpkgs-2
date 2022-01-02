From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 02 Jan 2022 14:02:13 +0000
Message-ID: <152733.rc777214435@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc777212745@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc777212745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r777214435
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    xvfb-run
> +  ];
> +
> +  preCheck = let
> +    gds = gsettings-desktop-schemas;

Yes it does. It makes the line 78 chars long and readable in a vertical split instead of 122 chars long and unreadable.

Not fixing that.
