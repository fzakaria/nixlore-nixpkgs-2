From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 18:29:13 +0000
Message-ID: <244696.rc1270969728@nixpkgs.nixlore.dev>
In-Reply-To: <244696.patch.2ac8874f7d0c@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev> <244696.patch.2ac8874f7d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#discussion_r1270969728
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/update_impl.py b/pkgs/development/tools/parsing/tree-sitter/update_impl.py
> @@ -17,6 +18,15 @@
>  Args = Iterator[str]
>  
>  
> +# Latest release from neovim https://api.github.com/repos/tree-sitter/tree-sitter-bash/releases/latest
> +# TODO: Unhardcode this? Pass it in from nix?
> +MIN_TIMESTAMP = "2023-05-29T11:24:38Z"

Apologies for hardcoding this, I just didn't have time to refactor the arg passing right now.
