From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjobs: init at 20200726
Date: Sun, 16 May 2021 07:31:43 +0000
Message-ID: <121999.rc633055748@nixpkgs.nixlore.dev>
In-Reply-To: <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
References: <121999@nixpkgs.nixlore.dev> <121999.patch.f088ce558f74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121999#discussion_r633055748
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xjobs/default.nix b/pkgs/tools/misc/xjobs/default.nix
> @@ -0,0 +1,65 @@
> +{ lib, stdenv, fetchurl,
> +flex, ncurses, which
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "20200726";
> +  pname = "xjobs";

```suggestion
  pname = "xjobs";
  version = "20200726";
```
This is normally the default order, not a big deal but whatever
