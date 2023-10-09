From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mov-cli: unstable-2022-06-30 -> 1.5.4
Date: Mon, 09 Oct 2023 22:50:50 +0000
Message-ID: <260066.rc1350934116@nixpkgs.nixlore.dev>
In-Reply-To: <260066.patch.292a1850725e@nixpkgs.nixlore.dev>
References: <260066@nixpkgs.nixlore.dev> <260066.patch.292a1850725e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260066#discussion_r1350934116
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/krfzf-py/default.nix b/pkgs/development/python-modules/krfzf-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    poetry-core
> +  ];
> +
> +  pythonImportsCheck = [ "fzf" ];
> +
> +  meta = with lib; {
> +    description = "Fzf.py - A Pythonic Fzf Wrapper";
> +    homepage = "https://pypi.org/project/krfzf-py/";

```suggestion
    homepage = "https://github.com/justfoolingaround/fzf.py";
```
