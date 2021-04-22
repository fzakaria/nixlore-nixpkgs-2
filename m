From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildDartPackage: init, dart-sass: init at 1.26.10
Date: Thu, 22 Apr 2021 19:47:13 +0000
Message-ID: <92814.rc618692585@nixpkgs.nixlore.dev>
In-Reply-To: <92814.patch.3aee7d1ac106@nixpkgs.nixlore.dev>
References: <92814@nixpkgs.nixlore.dev> <92814.patch.3aee7d1ac106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92814#discussion_r618692585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/dart.section.md b/doc/languages-frameworks/dart.section.md
> @@ -0,0 +1,130 @@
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
