From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Tue, 07 Jul 2020 09:16:09 +0000
Message-ID: <91656.rc450724002@nixpkgs.nixlore.dev>
In-Reply-To: <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev> <91656.patch.a957776ee244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#discussion_r450724002
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -71,6 +70,12 @@ def f_retry(*args: Any, **kwargs: Any) -> Any:
>  
>      return deco_retry
>  
> +def makeRequest(url: str) -> urllib.request.Request:

Actually I forgot we are doing python here. Did too much rust/go lately:

```suggestion
def make_request(url: str) -> urllib.request.Request:
```
