From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:50:39 +0000
Message-ID: <250349.rc1300141871@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300141871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/svgelements/default.nix b/pkgs/development/python-modules/svgelements/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  disabledTests = [
> +    "test_image_preserveaspectratio"
> +    "test_image_preserveaspectratio_default"
> +  ];
> +
> +  meta = with lib; {
> +    description = "SVG Parsing for Elements, Paths, and other SVG Objects";
> +    homepage = "https://github.com/meerk40t/svgelements";

```suggestion
    homepage = "https://github.com/meerk40t/svgelements";
    changelog = "https://github.com/meerk40t/svgelements/releases/tag/${version}";
```
