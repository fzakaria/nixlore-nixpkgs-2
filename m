From: "harvidsen" <harvidsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oracledb: init at 1.2.2
Date: Wed, 22 Feb 2023 09:39:29 +0000
Message-ID: <217491.rc1114069936@nixpkgs.nixlore.dev>
In-Reply-To: <217491.rc1113794450@nixpkgs.nixlore.dev>
References: <217491@nixpkgs.nixlore.dev> <217491.rc1113794450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217491#discussion_r1114069936
X-GitHub-Login: harvidsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oracledb/default.nix b/pkgs/development/python-modules/oracledb/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    "oracledb"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python driver for Oracle Database";
> +    homepage = "https://oracle.github.io/python-oracledb";
> +    changelog = "https://github.com/oracle/python-oracledb/blob/v${version}/doc/src/release_notes.rst";
> +    license = with licenses; [ asl20 /* and or */ upl ];

Yes, the package uses a [dual-licensing](https://github.com/oracle/python-oracledb/blob/main/setup.cfg#L18) model. As mentioned https://github.com/NixOS/nixpkgs/pull/217491#discussion_r1112994033.
