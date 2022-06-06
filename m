From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 16:42:41 +0000
Message-ID: <172413.rc890336358@nixpkgs.nixlore.dev>
In-Reply-To: <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890336358
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18888,23 +19078,25 @@ let
> [...]
> +    };
> +    propagatedBuildInputs = [ PodMarkdown ];
> +    buildInputs = [ TestDifferences ];
> +    meta = {
> +      description = "Convert POD to Github's specific markdown";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +      mainProgram = "pod2github";
> +    };

Unrelated indentation change
