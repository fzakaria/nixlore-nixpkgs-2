From: "vsoch" <vsoch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Tue, 08 Nov 2022 16:40:44 +0000
Message-ID: <198721.rc1016873913@nixpkgs.nixlore.dev>
In-Reply-To: <198721.rc1016497138@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.rc1016497138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1016873913
X-GitHub-Login: vsoch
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

To be clear - you mean at the end of the file?
