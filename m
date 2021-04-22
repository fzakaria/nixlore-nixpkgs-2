From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 22 Apr 2021 19:44:59 +0000
Message-ID: <92814.rc618691191@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.981130fe3594@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.981130fe3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r618691191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dart-sass/default.nix b/pkgs/development/tools/dart-sass/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pubSha256 = "00n9vawlzb57m1m00f6hn0xd0mka80bbygid77rj2k1cd5glwvzp";
> +
> +  executables = {
> +    dart-sass = "sass";
> +    sass = "sass";
> +  };
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```
