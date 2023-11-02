From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srm: 1.2.15 -> 1.2.15-unstable-2017-12-18
Date: Thu, 02 Nov 2023 19:05:10 +0000
Message-ID: <236001.rc1380658495@nixpkgs.nixlore.dev>
In-Reply-To: <236001.rc1380635533@nixpkgs.nixlore.dev>
References: <236001@nixpkgs.nixlore.dev> <236001.rc1380635533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236001#discussion_r1380658495
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/srm/default.nix b/pkgs/tools/security/srm/default.nix
> @@ -1,14 +1,18 @@
> [...]
> -    sha256 = "10sjarhprs6s4zandndg720528rcnd4xk8dl48pjj7li1q9c30vm";
> +  src = fetchsvn {
> +    url = "svn://svn.code.sf.net/p/srm/srm/trunk/";
> +    rev = "268";
> +    sha256 = "sha256-bY8p6IS5zeByoe/uTmvBAaBN4Wu7J19dVSpbtqx4OeQ=";
>    };
>  
> +  patches = [ ./fix-output-in-verbose-mode.patch ];

![](https://0x0.st/s/pvJEWMqoOHd95w7HCbjAkA/Hy7y.png)
