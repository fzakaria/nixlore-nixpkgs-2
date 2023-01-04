From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pynitrokey: fix build and update to 0.4.31
Date: Wed, 04 Jan 2023 09:46:04 +0000
Message-ID: <195816.rc1061301647@nixpkgs.nixlore.dev>
In-Reply-To: <195816.rc1060834936@nixpkgs.nixlore.dev>
References: <195816@nixpkgs.nixlore.dev> <195816.rc1060834936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195816#discussion_r1061301647
X-GitHub-Login: jojosch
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

This was added to nixpkgs in the meantime in #204536. Should I fix just the typo in this PR or should we wait for the next  update of `click-command-tree` and fix the typo in that PR?
