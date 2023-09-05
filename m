From: "linuxissuper" <linuxissuper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtool: init at 0.12.0
Date: Tue, 05 Sep 2023 16:46:51 +0000
Message-ID: <226460.rc1316145499@nixpkgs.nixlore.dev>
In-Reply-To: <226460.rc1313809334@nixpkgs.nixlore.dev>
References: <226460@nixpkgs.nixlore.dev> <226460.rc1313809334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226460#discussion_r1316145499
X-GitHub-Login: linuxissuper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dtool/default.nix b/pkgs/tools/misc/dtool/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  meta = with lib; {
> +    description = "A command-line tool collection to assist development written in RUST";
> +    homepage = "https://github.com/guoxbin/dtool";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

I've added myself
