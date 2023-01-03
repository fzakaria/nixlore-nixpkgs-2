From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pynitrokey: fix build and update to 0.4.31
Date: Tue, 03 Jan 2023 18:10:12 +0000
Message-ID: <195816.rc1060834936@nixpkgs.nixlore.dev>
In-Reply-To: <195816.r1234932675@nixpkgs.nixlore.dev>
References: <195816@nixpkgs.nixlore.dev> <195816.r1234932675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195816#discussion_r1060834936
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

c -> C
