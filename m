From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klee: build with klee-uclibc
Date: Mon, 21 Feb 2022 00:24:40 +0000
Message-ID: <156413.rc810709857@nixpkgs.nixlore.dev>
In-Reply-To: <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
References: <156413@nixpkgs.nixlore.dev> <156413.patch.98a951c50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156413#discussion_r810709857
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/default.nix b/pkgs/applications/science/logic/klee/default.nix
> @@ -66,21 +99,40 @@ stdenv.mkDerivation rec {
> [...]
> +     */
>      {
>        name = "fix-gtest";
>        sha256 = "F+/6videwJZz4sDF9lnV4B8lMx6W11KFJ0Q8t1qUDf4=";
>        url = "https://github.com/klee/klee/pull/1458.patch";
>      }
> +
> +    /* This patch fixes test compile issues with glibc 2.33+. */

```suggestion
    # This patch fixes test compile issues with glibc 2.33+
```
