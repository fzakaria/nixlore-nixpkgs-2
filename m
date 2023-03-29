From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blis: 0.9.1 -> 0.7.9
Date: Wed, 29 Mar 2023 10:17:51 +0000
Message-ID: <223722.rc1151713463@nixpkgs.nixlore.dev>
In-Reply-To: <223722.patch.1ef879bc4f9c@nixpkgs.nixlore.dev>
References: <223722@nixpkgs.nixlore.dev> <223722.patch.1ef879bc4f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223722#discussion_r1151713463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blis/default.nix b/pkgs/development/python-modules/blis/default.nix
> @@ -45,10 +45,15 @@ buildPythonPackage rec {
>      "blis"
>    ];
>  
> +  passthru = {
> +    skipBulkUpdate = true;

Really needs to come with an explanation.
