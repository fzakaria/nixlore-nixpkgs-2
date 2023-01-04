From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pynitrokey: fix build and update to 0.4.31
Date: Wed, 04 Jan 2023 20:30:27 +0000
Message-ID: <195816.rc1061858701@nixpkgs.nixlore.dev>
In-Reply-To: <195816.rc1060834936@nixpkgs.nixlore.dev>
References: <195816@nixpkgs.nixlore.dev> <195816.rc1060834936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195816#discussion_r1061858701
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-command-tree/default.nix b/pkgs/development/python-modules/click-command-tree/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  pytestFlagsArray = [ "tests.py" ];
> +
> +  pythonImportsCheck = [
> +    "click_command_tree"
> +  ];
> +
> +  meta = with lib; {
> +    description = "click plugin to show the command tree of your CLI";

Not a big deal if it's already been approved and merged.
