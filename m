From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squawk: init at 0.20.0
Date: Sat, 11 Feb 2023 10:11:18 +0000
Message-ID: <214481.rc1103587445@nixpkgs.nixlore.dev>
In-Reply-To: <214481.patch.206da520053c@nixpkgs.nixlore.dev>
References: <214481@nixpkgs.nixlore.dev> <214481.patch.206da520053c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214481#discussion_r1103587445
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/squawk/default.nix b/pkgs/development/tools/squawk/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Linter for PostgreSQL, focused on migrations";
> +    homepage = "https://squawkhq.com/";
> +    changelog = "https://github.com/sbdchd/squawk/blob/master/CHANGELOG.md";
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ andrewsmith ];
> +    platforms = platforms.all;

buildRustPackage already set [platforms](https://github.com/NixOS/nixpkgs/blob/cf16690d1dd14ea6cfe1e3ba989b13889da3441e/pkgs/build-support/rust/build-rust-package/default.nix#L161-L164)
```suggestion
```
