From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-simple-hooks: init at 0.1.5
Date: Sat, 01 Apr 2023 01:20:10 +0000
Message-ID: <222899.rc1155033763@nixpkgs.nixlore.dev>
In-Reply-To: <222899.patch.3dced15a96a8@nixpkgs.nixlore.dev>
References: <222899@nixpkgs.nixlore.dev> <222899.patch.3dced15a96a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222899#discussion_r1155033763
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-hooks/default.nix b/pkgs/development/python-modules/mkdocs-simple-hooks/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  # disable failing tests
> +  disabledTests = [
> +    "test_no_hooks_defined"
> +    "test_no_attribute"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Define your own hooks for mkdocs, without having to create a new package";

```suggestion
    description = "Define your own hooks for mkdocs, without having to create a new package.";
```
