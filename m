From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meslo-lgs-nf: init at git-2020-03-22
Date: Sun, 27 Dec 2020 18:31:31 +0000
Message-ID: <107745.rc549149543@nixpkgs.nixlore.dev>
In-Reply-To: <107745.patch.4e9e2ed1a603@nixpkgs.nixlore.dev>
References: <107745@nixpkgs.nixlore.dev> <107745.patch.4e9e2ed1a603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107745#discussion_r549149543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/meslo-lgs-nf/default.nix b/pkgs/data/fonts/meslo-lgs-nf/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "meslo-lgs-nf";
> +  version = "git-2020-03-22";

```suggestion
  version = "2020-03-22";
```
