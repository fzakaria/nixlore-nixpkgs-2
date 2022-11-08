From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Tue, 08 Nov 2022 11:31:40 +0000
Message-ID: <198721.rc1016497138@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1016497138
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/adiak/default.nix b/pkgs/development/libraries/adiak/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    owner = "LLNL";
> +    repo = "Adiak";
> +    rev = "950e3bfb91519ecb7b7ee7fa3063bfab23c0e2c9";
> +    hash = "sha256-3thZAvob06pwTga5+UePOf68ipX1oo+sMVYTspZd6Zk=";
> +    fetchSubmodules = true;
> +  };
> +
> +  meta = with lib; {

meta goes last in the attrset
