From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Fri, 18 Dec 2020 15:52:04 +0000
Message-ID: <104694.rc545923857@nixpkgs.nixlore.dev>
In-Reply-To: <104694.patch.fa8a2b5bc4d6@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.patch.fa8a2b5bc4d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r545923857
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy-garden/default.nix b/pkgs/development/python-modules/kivy-garden/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  pythonImportsCheck = [ "garden" ];
> +
> +  meta = with lib; {
> +    description = "The kivy garden installation script, split into its own package for convenient use in buildozer.";
> +    homepage = "https://pypi.python.org/pypi/kivy-garden";
> +    license = licenses.mit;
> +    maintainers = [ ];

Please add yourself as a maintainer when adding a new package.

https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages
