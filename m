From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 08:10:37 +0000
Message-ID: <208478.rc1059879751@nixpkgs.nixlore.dev>
In-Reply-To: <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059879751
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -1,8 +1,55 @@
> [...]
> +# An useful tool to explore dependencies across stages is to use
> +# '__bootPackages' attribute of 'stdenv. Examples of last 3 stages:
> +# - stdenv
> +# - stdenv.__bootPackages.stdenv
> +# - stdenv.__bootPackages.stdenv.__bootPackages.stdenv
> +# - ... and so on.
> +#
> +# To explore build-time dependencies in graphincal form one can use

```suggestion
# To explore build-time dependencies in graphical form one can use
```
