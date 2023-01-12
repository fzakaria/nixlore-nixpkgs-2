From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] home-assistant: Add matter support
Date: Thu, 12 Jan 2023 09:52:17 +0000
Message-ID: <210297.rc1067913993@nixpkgs.nixlore.dev>
In-Reply-To: <210297.patch.76e064820342@nixpkgs.nixlore.dev>
References: <210297@nixpkgs.nixlore.dev> <210297.patch.76e064820342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210297#discussion_r1067913993
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mobly/default.nix b/pkgs/development/python-modules/mobly/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  checkInputs = [
> +    procps
> +    pytestCheckHook
> +    pytz
> +  ];
> +
> +  meta = with lib; {
> +    changelog = "";

```suggestion
    changelog = "https://github.com/google/mobly/blob/${src.rev}/CHANGELOG.md";
```
