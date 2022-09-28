From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2022.11.11881005 -> 2022.15.12711056
Date: Wed, 28 Sep 2022 20:12:25 +0000
Message-ID: <191145.rc982820452@nixpkgs.nixlore.dev>
In-Reply-To: <191145.patch.1dde052d3c8b@nixpkgs.nixlore.dev>
References: <191145@nixpkgs.nixlore.dev> <191145.patch.1dde052d3c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191145#discussion_r982820452
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/python/default.nix b/pkgs/applications/editors/vscode/extensions/python/default.nix
> @@ -6,14 +6,21 @@
> [...]
> -vscode-utils.buildVscodeMarketplaceExtension {
> +vscode-utils.buildVscodeMarketplaceExtension rec {
>    mktplcRef = {
>      name = "python";
>      publisher = "ms-python";
> -    version = "2022.11.11881005";
> -    sha256 = "sha256-8NH/aWIAwSpVRi3cvBCpvO8MVzIoRaXxADmWp6DuUb8=";
> +    version = "2022.15.12631011";

```suggestion
    version = "2022.15.12711056";
```
