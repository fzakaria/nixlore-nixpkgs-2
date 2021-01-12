From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: 0.17.0 -> 0.18.0
Date: Tue, 12 Jan 2021 13:59:25 +0000
Message-ID: <109114.rc555788772@nixpkgs.nixlore.dev>
In-Reply-To: <109114.patch.100bf61e6fec@nixpkgs.nixlore.dev>
References: <109114@nixpkgs.nixlore.dev> <109114.patch.100bf61e6fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109114#discussion_r555788772
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -31,7 +37,7 @@ toPythonModule (buildPythonApplication rec {
>    ];
>  
>    preCheck = ''
> -    rm tests/test_robot.py # A variable that is imported is commented out
> +    #rm tests/test_robot.py # A variable that is imported is commented out

Please remove this if it is no longer required.
