From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-secretsmanager-caching: init at 1.1.1.5
Date: Thu, 11 May 2023 10:08:44 +0000
Message-ID: <231068.rc1190945903@nixpkgs.nixlore.dev>
In-Reply-To: <231068.patch.f02865c040a2@nixpkgs.nixlore.dev>
References: <231068@nixpkgs.nixlore.dev> <231068.patch.f02865c040a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231068#discussion_r1190945903
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "aws_secretsmanager_caching"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Client-side AWS Secrets Manager caching library";

Should propably be `Client-side AWS secrets manager caching library`
