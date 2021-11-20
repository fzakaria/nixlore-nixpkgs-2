From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gistyc: add tests
Date: Sat, 20 Nov 2021 14:31:41 +0000
Message-ID: <146547.rc753680607@nixpkgs.nixlore.dev>
In-Reply-To: <146547.rc753633738@nixpkgs.nixlore.dev>
References: <146547@nixpkgs.nixlore.dev> <146547.rc753633738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146547#discussion_r753680607
X-GitHub-Login: AndersonTorres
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

Looks like they need networking.
