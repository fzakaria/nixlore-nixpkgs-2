From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-utilities: version test
Date: Thu, 06 May 2021 23:47:10 +0000
Message-ID: <121896.rc627834097@nixpkgs.nixlore.dev>
In-Reply-To: <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
References: <121896@nixpkgs.nixlore.dev> <121896.patch.b68130fd2cb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121896#discussion_r627834097
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
> @@ -541,4 +541,31 @@ rec {
>        phases = "unpackPhase patchPhase installPhase";
>        installPhase = "cp -R ./ $out";
>      };
> +
> +  /* Checks the command output contains the specified version
> +   *

```suggestion
  /* Checks the command output contains the specified version.
   *
   * Although simplistic, this test assures that the main program
   * can run. While there's no substitute for a real test case,
   * it does catch dynamic linking errors and such.
   *
```

Clarify the purpose, or at least why I would use it.
