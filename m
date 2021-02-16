From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Sagemaker
Date: Tue, 16 Feb 2021 23:23:58 +0000
Message-ID: <113338.rc577209372@nixpkgs.nixlore.dev>
In-Reply-To: <113338.patch.4f74a659df0a@nixpkgs.nixlore.dev>
References: <113338@nixpkgs.nixlore.dev> <113338.patch.4f74a659df0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113338#discussion_r577209372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smdebug-rulesconfig/default.nix b/pkgs/development/python-modules/smdebug-rulesconfig/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [  ];
> +
> +  meta = with lib; {
> +    description =
> +      "These builtin rules are available in Amazon SageMaker";

```suggestion
    description = "These builtin rules are available in Amazon SageMaker";
```
