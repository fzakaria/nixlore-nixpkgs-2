From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mashumaro: init at 3.8.1
Date: Wed, 28 Jun 2023 10:18:07 +0000
Message-ID: <240234.rc1245005617@nixpkgs.nixlore.dev>
In-Reply-To: <240234.rc1244682327@nixpkgs.nixlore.dev>
References: <240234@nixpkgs.nixlore.dev> <240234.rc1244682327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240234#discussion_r1245005617
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    tomli
> +  ];
> +
> +  pythonImportsCheck = [
> +    "mashumaro"
> +  ];
> +
> +  meta = with lib; {

Of course, I added:
```
changelog = "https://github.com/Fatal1ty/mashumaro/releases/tag/v${version}";
```
