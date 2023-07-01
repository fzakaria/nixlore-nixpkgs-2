From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.pywick: fix build; python310Packages.qudida: init at 0.0.4; python310Packages.albumentations: init at 1.3.1
Date: Sat, 01 Jul 2023 02:43:39 +0000
Message-ID: <240836.rc1248402061@nixpkgs.nixlore.dev>
In-Reply-To: <240836.patch.a624ca4b94c3@nixpkgs.nixlore.dev>
References: <240836@nixpkgs.nixlore.dev> <240836.patch.a624ca4b94c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240836#discussion_r1248402061
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/albumentations/default.nix b/pkgs/development/python-modules/albumentations/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    "test_transforms"
> +  ];
> +
> +  pythonImportsCheck = [ "albumentations" ];
> +
> +  meta = with lib; {
> +    description = "Fast image augmentation library and easy to use wrapper around other libraries";
> +    homepage = "https://pypi.org/project/albumentations/";

consider adding `changelog = "https://github.com/albumentations-team/albumentations/releases/tag/{version}";`
