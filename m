From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Tue, 19 Jan 2021 14:23:05 +0000
Message-ID: <109917.rc560210926@nixpkgs.nixlore.dev>
In-Reply-To: <109917.patch.f54456ed9662@nixpkgs.nixlore.dev>
References: <109917@nixpkgs.nixlore.dev> <109917.patch.f54456ed9662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917#discussion_r560210926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/sqlx-cli/default.nix b/pkgs/development/tools/rust/sqlx-cli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "sqlx-cli";
> +  version = "0.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "launchbadge";
> +    repo = "sqlx";
> +    rev = "v0.4.2";

```suggestion
    rev = "v${version}";
```
