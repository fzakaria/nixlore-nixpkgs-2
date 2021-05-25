From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uivonim: init at 20210524
Date: Tue, 25 May 2021 01:41:01 +0000
Message-ID: <124270.rc638394957@nixpkgs.nixlore.dev>
In-Reply-To: <124270.patch.c2fbb335d50a@nixpkgs.nixlore.dev>
References: <124270@nixpkgs.nixlore.dev> <124270.patch.c2fbb335d50a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124270#discussion_r638394957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
> @@ -0,0 +1,73 @@
> +{ lib, mkYarnPackage, fetchFromGitHub, electron, makeWrapper }:
> +
> +mkYarnPackage rec {
> +  pname = "uivonim";
> +  version = "20210524";

```suggestion
  version = "unstable-2021-05-24";
```
