From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 11:43:30 +0000
Message-ID: <146795.rc775133675@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc774560408@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc774560408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775133675
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tetrd.nix b/nixos/modules/services/networking/tetrd.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = "${pkgs.tetrd}/opt/Tetrd/bin/tetrd";
> +        Restart = "always";
> +        RuntimeDirectory = "tetrd";
> +        RootDirectory = "/run/tetrd";
> +        DynamicUser = true;
> +        PermissionsStartOnly = true;

Oh! I wasn't even aware ``PermissionsStartOnly`` was deprecated.
I see what that ``+`` is about now, haha.
