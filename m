From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quintom-cursor-theme: init at 2019-10-24
Date: Tue, 25 May 2021 11:29:47 +0000
Message-ID: <124360.rc638701534@nixpkgs.nixlore.dev>
In-Reply-To: <124360.patch.b54a842529a6@nixpkgs.nixlore.dev>
References: <124360@nixpkgs.nixlore.dev> <124360.patch.b54a842529a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124360#discussion_r638701534
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/quintom-cursor-theme/default.nix b/pkgs/data/icons/quintom-cursor-theme/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitLab, lib }:
> +  stdenv.mkDerivation rec {
> +    name = "${package-name}-${version}";
> +    package-name = "quintom-cursor-theme";

```suggestion
    pname = "quintom-cursor-theme";
```
