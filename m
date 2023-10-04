From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-azure-login: use fetchYarnDeps
Date: Wed, 04 Oct 2023 20:24:56 +0000
Message-ID: <258262.rc1346419264@nixpkgs.nixlore.dev>
In-Reply-To: <258262.patch.9c3b920041b8@nixpkgs.nixlore.dev>
References: <258262@nixpkgs.nixlore.dev> <258262.patch.9c3b920041b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258262#discussion_r1346419264
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-azure-login/package.nix b/pkgs/by-name/aw/aws-azure-login/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Use Azure AD SSO to log into the AWS via CLI";
> +    homepage = "https://github.com/aws-azure-login/aws-azure-login";
> +    license = lib.licenses.mit;
> +    mainProgram = "aws-azure-login";
> +    maintainers = with lib.maintainers; [ yurrriq ];

I'm not using this anymore so should probably not be the maintainer.
