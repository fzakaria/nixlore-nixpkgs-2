From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tree-sitter: Improve update script, update grammars
Date: Fri, 21 Jul 2023 21:33:33 +0000
Message-ID: <244696.rc1271125504@nixpkgs.nixlore.dev>
In-Reply-To: <244696.rc1270969728@nixpkgs.nixlore.dev>
References: <244696@nixpkgs.nixlore.dev> <244696.rc1270969728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244696#discussion_r1271125504
X-GitHub-Login: DPDmancul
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

Yes I could do it in the next days, if this PR should go on
