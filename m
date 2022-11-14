From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Mon, 14 Nov 2022 07:14:26 +0000
Message-ID: <161005.rc1021141588@nixpkgs.nixlore.dev>
In-Reply-To: <161005.patch.e0faf61e7305@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev> <161005.patch.e0faf61e7305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#discussion_r1021141588
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -45,6 +44,8 @@
>    else if withMotif then "motif"
>    else if withAthena then "athena"
>    else "lucid")
> +, systemdSupport ? stdenv.isLinux
> +, systemd

```suggestion
, systemdSupport ? stdenv.isLinux, systemd
```

This is internally inconsistent styling with other single-package options.
