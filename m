From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.camply: init at 0.22.1
Date: Sat, 03 Jun 2023 10:31:36 +0000
Message-ID: <184315.rc1215407543@nixpkgs.nixlore.dev>
In-Reply-To: <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
References: <184315@nixpkgs.nixlore.dev> <184315.patch.93eb7afba7eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184315#discussion_r1215407543
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/camply/default.nix b/pkgs/development/python-modules/camply/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    rich
> +    rich-click
> +    tenacity
> +  ];
> +
> +  pythonImportsCheckHook = [ "camply" ];
> +
> +  meta = with lib; {

```suggestion
  meta = with lib; {
    changelog = "https://github.com/juftin/camply/releases/tag/v${version}";
```
