From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tqdm: 4.54.1 -> 4.58.0
Date: Fri, 26 Feb 2021 19:52:22 +0000
Message-ID: <114500.rc583881210@nixpkgs.nixlore.dev>
In-Reply-To: <114500.rc583879870@nixpkgs.nixlore.dev>
References: <114500@nixpkgs.nixlore.dev> <114500.rc583879870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114500#discussion_r583881210
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
> @@ -7,22 +7,32 @@
> [...]
>    ];
>  
> -  checkInputs = [ nose coverage glibcLocales flake8 pytestCheckHook ];
> +  checkInputs = [
> +    nose
> +    coverage
> +    glibcLocales
> +    flake8

No `checkInputs` where removed, just flowed them into multiple lines as the line was getting pretty long
