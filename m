From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.urwidtrees: 1.0.2 -> 1.0.3
Date: Sun, 08 Nov 2020 21:06:06 +0000
Message-ID: <103149.rc519477093@nixpkgs.nixlore.dev>
In-Reply-To: <103149.patch.bb745900d730@nixpkgs.nixlore.dev>
References: <103149@nixpkgs.nixlore.dev> <103149.patch.bb745900d730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103149#discussion_r519477093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urwidtrees/default.nix b/pkgs/development/python-modules/urwidtrees/default.nix
> @@ -3,20 +3,21 @@
> [...]
> -    sha256 = "1n1kpidvkdnsqyb82vlvk78gmly96kh8351lqxn2pzgwwns6fml2";
> +    sha256 = "sha256-yGSjwagCd5TiwEFtF6ZhDuVqj4PTa5pVXhs8ebr2O/g=";
>    };
>  
> -  propagatedBuildInputs = [ urwid ];
> +  propagatedBuildInputs = [ urwid mock ];
>  
>    checkInputs = [ glibcLocales ];

```suggestion
  propagatedBuildInputs = [ urwid ];

  checkInputs = [ glibcLocales mock ];
```
