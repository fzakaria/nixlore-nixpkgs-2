From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/sftpgo: init, nixos/tests/sftpgo: init
Date: Mon, 01 Aug 2022 22:50:58 +0000
Message-ID: <184586.rc934976242@nixpkgs.nixlore.dev>
In-Reply-To: <184586.rc934944200@nixpkgs.nixlore.dev>
References: <184586@nixpkgs.nixlore.dev> <184586.rc934944200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184586#discussion_r934976242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/sftpgo.nix b/nixos/modules/services/web-apps/sftpgo.nix
> @@ -0,0 +1,370 @@
> [...]
> +        Which SFTPGo package to use.
> +      '';
> +    };
> +
> +    extraArgs = mkOption {
> +      type = with types; listOf str;
> +      default = [];
> +      description = mdDoc ''

There is currently no documentation about this which makes it really hard to enforce in PRs and it probably should require a grace period over one release. Also there will definitely be PRs that miss this.
