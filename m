From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grcov: init at 0.8.7
Date: Sat, 19 Feb 2022 12:15:04 +0000
Message-ID: <160834.rc810484437@nixpkgs.nixlore.dev>
In-Reply-To: <160834.rc810480431@nixpkgs.nixlore.dev>
References: <160834@nixpkgs.nixlore.dev> <160834.rc810480431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160834#discussion_r810484437
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/grcov/default.nix b/pkgs/development/tools/misc/grcov/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    "test_integration_zip_dir"
> +    "test_integration_zip_zip"
> +    ];
> +  skipFlag = test: "--skip " + test;
> +  in builtins.concatStringsSep " " (builtins.map skipFlag skipList);
> +
> +  meta = with lib; {
> +    maintainers = with maintainers; [ AndersonTorres DieracDelta ];

Sure! Would love to.
