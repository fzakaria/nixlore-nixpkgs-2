From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] docs: expand explanation of patchShebangs hook
Date: Sun, 20 Mar 2022 01:57:00 +0000
Message-ID: <121015.rc830547658@nixpkgs.nixlore.dev>
In-Reply-To: <121015.rc687548975@nixpkgs.nixlore.dev>
References: <121015@nixpkgs.nixlore.dev> <121015.rc687548975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121015#discussion_r830547658
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -909,7 +909,35 @@ This runs the strip command on installed binaries and libraries. This removes un
> [...]
> +stdenv.mkDerivation {
> +  # ...
> +  dontPatchShebangs = true;
> +  # ...
> +}
> +```
> +
> +The file [`patch-shebangs.sh`](https://github.com/NixOS/nixpkgs/blob/ca156a66b75999153d746f57a11a19222fd5cdfb/pkgs/build-support/setup-hooks/patch-shebangs.sh) defines the [`patchShebangs`](https://github.com/NixOS/nixpkgs/blob/ca156a66b75999153d746f57a11a19222fd5cdfb/pkgs/build-support/setup-hooks/patch-shebangs.sh#L24) function. It is used to implement [`patchShebangsAuto`](https://github.com/NixOS/nixpkgs/blob/ca156a66b75999153d746f57a11a19222fd5cdfb/pkgs/build-support/setup-hooks/patch-shebangs.sh#L107), the [setup hook](#ssec-setup-hooks) that is registered to run during the [fixup phase](#ssec-fixup-phase) by default.

> But they would read an outdated version. I think it is better to point to wrong lines than to an old version.

Personally, I would find the wrong link more confusing. Especially, since GitHub shows you the commit date but you have little way of knowing whether the link you clicked points to the place author intended.
