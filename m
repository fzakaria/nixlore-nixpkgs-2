From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pywizlight: 0.4.1 -> 0.4.4
Date: Fri, 05 Feb 2021 16:59:07 +0000
Message-ID: <112043.rc571112103@nixpkgs.nixlore.dev>
In-Reply-To: <112043.patch.0e669b9e5144@nixpkgs.nixlore.dev>
References: <112043@nixpkgs.nixlore.dev> <112043.patch.0e669b9e5144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112043#discussion_r571112103
X-GitHub-Login: mweinelt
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

And that fails? Local networking should not be an issue afaik.
