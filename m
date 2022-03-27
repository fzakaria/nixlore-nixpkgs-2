From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffpass: init at 0.5.0
Date: Sun, 27 Mar 2022 13:03:06 +0000
Message-ID: <161195.rc835904639@nixpkgs.nixlore.dev>
In-Reply-To: <161195.patch.4bd49fe8f0b4@nixpkgs.nixlore.dev>
References: <161195@nixpkgs.nixlore.dev> <161195.patch.4bd49fe8f0b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161195#discussion_r835904639
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ffpass/default.nix b/pkgs/tools/security/ffpass/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    };
> +    propagatedBuildInputs = [ python37Packages.pycryptodome python37Packages.pyasn1 ];
> +
> +    meta = with lib; {
> +      homepage = "https://github.com/louisabraham/ffpass";
> +      description = "A tool to import and export Mozilla Firefox passwords";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ ];

That needs to be set.
