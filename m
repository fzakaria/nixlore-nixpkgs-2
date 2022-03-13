From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php.packages.phive: init at 0.15.0
Date: Sun, 13 Mar 2022 15:39:35 +0000
Message-ID: <163986.rc825466421@nixpkgs.nixlore.dev>
In-Reply-To: <163986.rc825454831@nixpkgs.nixlore.dev>
References: <163986@nixpkgs.nixlore.dev> <163986.rc825454831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163986#discussion_r825466421
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phive/default.nix b/pkgs/development/php-packages/phive/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  dontUnpack = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

I added all the missing hooks in PHP Packages in the second commit. Let me know if it can be merged within this PR.
