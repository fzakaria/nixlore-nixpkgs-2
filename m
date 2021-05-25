From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uivonim: init at 20210524
Date: Tue, 25 May 2021 08:21:38 +0000
Message-ID: <124270.rc638564770@nixpkgs.nixlore.dev>
In-Reply-To: <124270.rc638394957@nixpkgs.nixlore.dev>
References: <124270@nixpkgs.nixlore.dev> <124270.rc638394957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124270#discussion_r638564770
X-GitHub-Login: teto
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

for a big package such as  uiveonim (e.g., more likely to  be installed via nix-env), and also if that fits the maintainer workflow better, I think the manual could be overruled. I haven't followed closely but the `unstable` thing has been undecisive for a long time. We can change it once a consensus has been reached ?
