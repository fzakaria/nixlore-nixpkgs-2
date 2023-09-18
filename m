From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_lightningcss:_1.21.8_=E2=86=92_1.22.0?=
Date: Mon, 18 Sep 2023 20:57:30 +0000
Message-ID: <255857.rc1329272487@nixpkgs.nixlore.dev>
In-Reply-To: <255857.patch.b271eb8aabdf@nixpkgs.nixlore.dev>
References: <255857@nixpkgs.nixlore.dev> <255857.patch.b271eb8aabdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255857#discussion_r1329272487
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lightningcss/default.nix b/pkgs/development/tools/lightningcss/default.nix
> @@ -36,6 +36,7 @@ rustPlatform.buildRustPackage rec {
>      changelog = "https://github.com/parcel-bundler/lightningcss/releases/tag/v${version}";
>      license = licenses.mpl20;
>      maintainers = with maintainers; [ toastal ];
> +    meta.mainProgram = pname;

```suggestion
    mainProgram = "lightningcss";
```
