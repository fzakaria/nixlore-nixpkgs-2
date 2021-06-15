From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 2.12.2 -> 2.13.1
Date: Tue, 15 Jun 2021 19:58:30 +0000
Message-ID: <126979.rc652108902@nixpkgs.nixlore.dev>
In-Reply-To: <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
References: <126979@nixpkgs.nixlore.dev> <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126979#discussion_r652108902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
> @@ -2,33 +2,36 @@
> [...]
> +        "${base}/stable/release/${version}/sdk/dartsdk-linux-${i686}-release.zip";
> +      sha256 = "0zv4q8xv2i08a6izpyhhnil75qhs40m5mgyvjqjsswqkwqdf7lkj";
>      };
>      "${version}-aarch64-linux" = fetchurl {
> -      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${aarch64}-release.zip";
> -      sha256 = "0rqsmzl5g5kgk54qb03kamjm5n5g5pqfl79np37xdzwqbv0zx22b";
> +      url =
> +        "${base}/stable/release/${version}/sdk/dartsdk-linux-${aarch64}-release.zip";

```suggestion
      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${aarch64}-release.zip";
```
