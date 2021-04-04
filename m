From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/getty: add services.getty.extraArgs
Date: Sun, 04 Apr 2021 23:15:36 +0000
Message-ID: <114465.rc606865668@nixpkgs.nixlore.dev>
In-Reply-To: <114465.patch.302fcc467480@nixpkgs.nixlore.dev>
References: <114465@nixpkgs.nixlore.dev> <114465.patch.302fcc467480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114465#discussion_r606865668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -54,7 +53,16 @@ in
>            will not be invoked with a <option>--login-options</option>
>            option.
>          '';
> -        example = "-h darkstar -- \u";
> +        example = "-h darkstar -- \\u";

~~Is the \ added by accident or purpose?~~ nvm
