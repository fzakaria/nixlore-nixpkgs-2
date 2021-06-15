From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.12.2 -> 2.13.1
Date: Tue, 15 Jun 2021 19:58:23 +0000
Message-ID: <126979.rc652108811@nixpkgs.nixlore.dev>
In-Reply-To: <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
References: <126979@nixpkgs.nixlore.dev> <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126979#discussion_r652108811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -2,33 +2,36 @@
> [...]
> +        "${base}/stable/release/${version}/sdk/dartsdk-linux-${x86_64}-release.zip";
> +      sha256 = "0zq8wngyrw01wjc5s6w1vz2jndms09ifiymjjixxby9k41mr6jrq";
>      };
>      "${version}-i686-linux" = fetchurl {
> -      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${i686}-release.zip";
> -      sha256 = "1wngxba71j20gq9vy7n8q0m9rnqs047xm5b03bxk3hhaq6dyzkwn";
> +      url =
> +        "${base}/stable/release/${version}/sdk/dartsdk-linux-${i686}-release.zip";

```suggestion
      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${i686}-release.zip";
```
