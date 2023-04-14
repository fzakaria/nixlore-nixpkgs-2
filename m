From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.enaml: add missing input
Date: Fri, 14 Apr 2023 09:29:49 +0000
Message-ID: <225972.rc1166584201@nixpkgs.nixlore.dev>
In-Reply-To: <225972.patch.5171e6a35646@nixpkgs.nixlore.dev>
References: <225972@nixpkgs.nixlore.dev> <225972.patch.5171e6a35646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225972#discussion_r1166584201
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/enaml/default.nix b/pkgs/development/python-modules/enaml/default.nix
> @@ -1,14 +1,15 @@
> [...]
> +, bytecode
> +, cppy
>  , fetchFromGitHub
> -, setuptools-scm
> -, atom
> -, ply
>  , kiwisolver
> +, pegen

Might be good to name pegen in the commit title/message, as the ordering update somewhat obscures that this is the input being added
