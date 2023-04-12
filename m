From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pgadmin: add package option
Date: Wed, 12 Apr 2023 23:02:10 +0000
Message-ID: <225946.rc1164744746@nixpkgs.nixlore.dev>
In-Reply-To: <225946.patch.0b522b2429c2@nixpkgs.nixlore.dev>
References: <225946@nixpkgs.nixlore.dev> <225946.patch.0b522b2429c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225946#discussion_r1164744746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
> @@ -36,6 +36,13 @@ in
>        default = 5050;
>      };
>  
> +    package = mkOption {

Please use mkPackageOption
