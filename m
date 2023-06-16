From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-container: 0.11 -> 0.12
Date: Fri, 16 Jun 2023 01:41:53 +0000
Message-ID: <237894.rc1231692941@nixpkgs.nixlore.dev>
In-Reply-To: <237894.patch.68f4a04143a7@nixpkgs.nixlore.dev>
References: <237894@nixpkgs.nixlore.dev> <237894.patch.68f4a04143a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237894#discussion_r1231692941
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/extra-container/default.nix b/pkgs/tools/virtualization/extra-container/default.nix
> @@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Run declarative containers without full system rebuilds";
>      homepage = "https://github.com/erikarvstedt/extra-container";
> +    changelog = "https://github.com/erikarvstedt/extra-container/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/erikarvstedt/extra-container/blob/${version}/CHANGELOG.md";
```
