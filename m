From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] document Import From Derivation (IFD) policy
Date: Sat, 10 Dec 2022 10:47:06 +0000
Message-ID: <204626.rc1045069786@nixpkgs.nixlore.dev>
In-Reply-To: <204626.rc1044990086@nixpkgs.nixlore.dev>
References: <204626@nixpkgs.nixlore.dev> <204626.rc1044990086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204626#discussion_r1045069786
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -670,3 +670,18 @@ stdenv.mkDerivation {
>    ...
>  }
>  ```
> +
> +### Import From Derivation {#ssec-import-from-derivation}
> +
> +Import From Derivation (IFD) is disallowed in Nixpkgs for performance reasons:
> +[Hydra] evaluates the entire package set, and sequential builds during evalation would increase evaluation times to become impractical.

Thanks, good catch.
