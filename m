From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pip-audit: init at 2.0.0
Date: Mon, 28 Mar 2022 11:33:17 +0000
Message-ID: <163588.rc836329501@nixpkgs.nixlore.dev>
In-Reply-To: <163588.rc835748468@nixpkgs.nixlore.dev>
References: <163588@nixpkgs.nixlore.dev> <163588.rc835748468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163588#discussion_r836329501
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pip-api/default.nix b/pkgs/development/python-modules/pip-api/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pip_api"
> +  ];
> +
> +
> +  disabledTests = [

I thought that I already fixed the the issues. Nevertheless, thanks again.
