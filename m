From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmium-tool: add meta.changelog
Date: Thu, 04 Feb 2021 08:58:03 +0000
Message-ID: <111809.rc570049335@nixpkgs.nixlore.dev>
In-Reply-To: <111809.patch.84cbe6e81378@nixpkgs.nixlore.dev>
References: <111809@nixpkgs.nixlore.dev> <111809.patch.84cbe6e81378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111809#discussion_r570049335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmium-tool/default.nix b/pkgs/applications/misc/osmium-tool/default.nix
> @@ -48,6 +48,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Multipurpose command line tool for working with OpenStreetMap data based on the Osmium library";
>      homepage = "https://osmcode.org/osmium-tool/";
> +    changelog = "https://github.com/osmcode/osmium-tool/blob/${version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/osmcode/osmium-tool/blob/v${version}/CHANGELOG.md";
```

https://github.com/osmcode/osmium-tool/blob/v1.13.1/CHANGELOG.md
