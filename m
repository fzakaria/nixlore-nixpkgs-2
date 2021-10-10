From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python minor package set update
Date: Sun, 10 Oct 2021 16:54:07 +0000
Message-ID: <141037.rc725667310@nixpkgs.nixlore.dev>
In-Reply-To: <141037@nixpkgs.nixlore.dev>
References: <141037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141037#discussion_r725667310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pudb/default.nix b/pkgs/development/python-modules/pudb/default.nix
> @@ -1,29 +1,46 @@
> [...]
> +  checkInputs = [
> +    pytest-mock
> +    pytestCheckHook
> +  ];
>  
>    # Tests fail on python 3 due to writes to the read-only home directory
> -  doCheck = !isPy3k;
> +  #doCheck = !isPy3k;

These comments can now be removed.
