From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wrap neovim but without its configuration file
Date: Wed, 21 Oct 2020 19:33:35 +0000
Message-ID: <101265.rc509612509@nixpkgs.nixlore.dev>
In-Reply-To: <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
References: <101265@nixpkgs.nixlore.dev> <101265.patch.11781ab26ce5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101265#discussion_r509612509
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -0,0 +1,178 @@
> [...]
> +    {
> +    withPython ? false
> +    , extraPythonPackages ? (_: [ ]) /* the function you would have passed to python.withPackages */
> +    , withPython3 ? true
> +    , extraPython3Packages ? (_: [ ]) /* the function you would have passed to python.withPackages */
> +    , withNodeJs ? false
> +    , withRuby ? true
> +    , configure ? { }

A comment would be helpful here, what is `configure`?
