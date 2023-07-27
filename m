From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mkdocs-git-revision-date-localized-plugin: init at 1.2.0
Date: Thu, 27 Jul 2023 23:08:50 +0000
Message-ID: <242851.rc1276913281@nixpkgs.nixlore.dev>
In-Reply-To: <242851.patch.821a77962d87@nixpkgs.nixlore.dev>
References: <242851@nixpkgs.nixlore.dev> <242851.patch.821a77962d87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242851#discussion_r1276913281
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix b/pkgs/development/python-modules/mkdocs-git-revision-date-localized-plugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, gitpython
> +, mkdocs
> +, pytz
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mkdocs-git-revision-date-localized-plugin";
> +  version = "1.2.0";

```suggestion
  version = "1.2.0";
  format = "setuptools";
```
Would you please add format explicitly?
