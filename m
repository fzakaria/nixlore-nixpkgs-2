From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zalgo: init at unstable-2020-08-26
Date: Wed, 28 Oct 2020 12:03:03 +0000
Message-ID: <101428.rc513388407@nixpkgs.nixlore.dev>
In-Reply-To: <101428.patch.383bd9f62f56@nixpkgs.nixlore.dev>
References: <101428@nixpkgs.nixlore.dev> <101428.patch.383bd9f62f56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101428#discussion_r513388407
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zalgo/default.nix b/pkgs/tools/misc/zalgo/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "zalgo-unstable-2020-08-26";

Using `name` is deprecated.
```suggestion
  pname = "zalgo-unstable";
  version = "2020-08-26";
```
