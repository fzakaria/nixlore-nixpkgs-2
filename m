From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.filetype: 1.0.10 -> 1.0.13
Date: Tue, 03 May 2022 06:25:04 +0000
Message-ID: <171115.rc863503706@nixpkgs.nixlore.dev>
In-Reply-To: <171115.rc862492994@nixpkgs.nixlore.dev>
References: <171115@nixpkgs.nixlore.dev> <171115.rc862492994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171115#discussion_r863503706
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/filetype/default.nix b/pkgs/development/python-modules/filetype/default.nix
> @@ -1,21 +1,41 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "filetype"
> +  ];
> +
> +  disabledTests = [
> +    # AttributeError: 'list' object has no attribute 'startswith'

Thanks, updated.
