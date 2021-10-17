From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awslimitchecker: init at 12.0.0
Date: Sun, 17 Oct 2021 07:14:37 +0000
Message-ID: <141518.rc730367571@nixpkgs.nixlore.dev>
In-Reply-To: <141518.rc730291657@nixpkgs.nixlore.dev>
References: <141518@nixpkgs.nixlore.dev> <141518.rc730291657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141518#discussion_r730367571
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awslimitchecker/default.nix b/pkgs/tools/admin/awslimitchecker/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    boto3
> +    botocore
> +    pytz
> +    termcolor
> +    versionfinder
> +  ];
> +
> +  checkInputs = with python3Packages; [

Applied https://github.com/NixOS/nixpkgs/pull/141518#discussion_r730366982 so this doesn't have to change.
