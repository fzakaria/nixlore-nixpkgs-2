From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: 0.69.2 -> 0.70.2
Date: Wed, 12 Jul 2023 06:06:14 +0000
Message-ID: <241667.rc1260641401@nixpkgs.nixlore.dev>
In-Reply-To: <241667.patch.b926effb7684@nixpkgs.nixlore.dev>
References: <241667@nixpkgs.nixlore.dev> <241667.patch.b926effb7684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241667#discussion_r1260641401
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -51,15 +55,6 @@ in
>        '';
>      };
>  
> -    sequelizeArguments = lib.mkOption {

Doesn't that also require a changelog note on a breaking change?
