From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Sat, 25 Dec 2021 02:32:32 +0000
Message-ID: <146795.rc775099459@nixpkgs.nixlore.dev>
In-Reply-To: <146795.rc774560408@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev> <146795.rc774560408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#discussion_r775099459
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

No worries! I appreciate it.
I initially force pushed the wrong version and then re-force-pushed the correct version, so it should be fixed now.
https://github.com/NixOS/nixpkgs/pull/146795/files#diff-35209b17171c21c45b771646355ad42716a9246807f1fae8aad0ca5b3009915fR18
