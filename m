From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Sun, 08 May 2022 21:14:12 +0000
Message-ID: <171354.rc867542437@nixpkgs.nixlore.dev>
In-Reply-To: <171354.patch.921f4f96eae4@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev> <171354.patch.921f4f96eae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#discussion_r867542437
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/relatorio/default.nix b/pkgs/development/python-modules/relatorio/default.nix
> @@ -1,24 +1,48 @@
> [...]
>    propagatedBuildInputs = [
>      genshi
>      lxml
> -    python-magic
>    ];
>  
> +  passthru.extras-require = {
> +    chart = [ /* pycha */ pyyaml ];

Whats up with pycha? Not packaged?
