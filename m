From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.abjad: init at 3.19
Date: Sun, 10 Sep 2023 03:14:54 +0000
Message-ID: <254114.rc1320681997@nixpkgs.nixlore.dev>
In-Reply-To: <254114.rc1320470270@nixpkgs.nixlore.dev>
References: <254114@nixpkgs.nixlore.dev> <254114.rc1320470270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254114#discussion_r1320681997
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uqbar/default.nix b/pkgs/development/python-modules/uqbar/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  pythonImportsCheck = [ "uqbar" ];
> +
> +  meta = {
> +    description = "Tools for creating Sphinx and Graphviz documentation";
> +    license = lib.licenses.mit;
> +    homepage = "https://github.com/josiah-wolf-oberholtzer/uqbar";
> +    changelog = "https://github.com/josiah-wolf-oberholtzer/uqbar/releases";

It probably will be fixed in the next release and can be left as is.
