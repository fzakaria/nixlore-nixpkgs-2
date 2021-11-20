From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gistyc: add tests
Date: Sat, 20 Nov 2021 04:47:06 +0000
Message-ID: <146547.rc753633738@nixpkgs.nixlore.dev>
In-Reply-To: <146547.patch.3a2f6a79e044@nixpkgs.nixlore.dev>
References: <146547@nixpkgs.nixlore.dev> <146547.patch.3a2f6a79e044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146547#discussion_r753633738
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gistyc/default.nix b/pkgs/development/python-modules/gistyc/default.nix
> @@ -21,6 +21,10 @@ buildPythonPackage rec {
>      requests
>    ];
>  
> +  pythonImportsCheck = [
> +    "gistyc"
> +  ];

The repository seems to have some tests. Can't we use them instead :thinking: ?

https://github.com/ThomasAlbin/gistyc/tree/main/tests
