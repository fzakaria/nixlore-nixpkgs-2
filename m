From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-cmt-cat: init at 4.2.0
Date: Tue, 02 Nov 2021 13:13:04 +0000
Message-ID: <144190.rc741041445@nixpkgs.nixlore.dev>
In-Reply-To: <144190.patch.4689cdd60973@nixpkgs.nixlore.dev>
References: <144190@nixpkgs.nixlore.dev> <144190.patch.4689cdd60973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144190#discussion_r741041445
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/intel-cmt-cat/default.nix b/pkgs/os-specific/linux/intel-cmt-cat/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  version = "v4.2.0";

```suggestion
  version = "4.2.0";
```
