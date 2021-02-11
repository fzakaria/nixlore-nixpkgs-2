From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywizlight: 0.4.1 -> 0.4.4
Date: Thu, 11 Feb 2021 14:13:21 +0000
Message-ID: <112043.rc574531833@nixpkgs.nixlore.dev>
In-Reply-To: <112043.rc571112103@nixpkgs.nixlore.dev>
References: <112043@nixpkgs.nixlore.dev> <112043.rc571112103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112043#discussion_r574531833
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywizlight/default.nix b/pkgs/development/python-modules/pywizlight/default.nix
> @@ -7,27 +7,28 @@
> [...]
>  
>    propagatedBuildInputs = [
>      asyncio-dgram
>      click
>    ];
>  
> -  # no tests are present
> +  # Tests requires network features (socketserver on localhost)

Some are failing...the test of the discovery feature and two tests for the timeout are not passing.
