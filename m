From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 16:43:45 +0000
Message-ID: <172413.rc890337345@nixpkgs.nixlore.dev>
In-Reply-To: <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890337345
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -21975,19 +22207,20 @@ let
> [...]
> +    propagatedBuildInputs = [ ModuleCPANTSAnalyse ];
> +    buildInputs = [ CPANMetaCheck TestDeep TestWarnings ];
> +    meta = {
> +      description = "Test the Kwalitee of a distribution before you release it";
> +      homepage = "https://github.com/karenetheridge/Test-Kwalitee";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +      mainProgram = "kwalitee-metrics";
> +    };

Unrelated indentation change
