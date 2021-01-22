From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bacula: adding types to all options
Date: Fri, 22 Jan 2021 10:06:19 +0000
Message-ID: <110444.rc562522753@nixpkgs.nixlore.dev>
In-Reply-To: <110444.patch.41f4784e652a@nixpkgs.nixlore.dev>
References: <110444@nixpkgs.nixlore.dev> <110444.patch.41f4784e652a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110444#discussion_r562522753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/bacula.nix b/nixos/modules/services/backup/bacula.nix
> @@ -3,7 +3,7 @@
>  # TODO: test configuration when building nixexpr (use -t parameter)
>  # TODO: support sqlite3 (it's deprecate?) and mysql
>  
> -with lib;
> +with lib; with types;

Please add types before the types.
