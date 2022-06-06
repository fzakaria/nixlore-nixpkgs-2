From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 16:41:00 +0000
Message-ID: <172413.rc890334953@nixpkgs.nixlore.dev>
In-Reply-To: <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890334953
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -4049,18 +4080,19 @@ let
> [...]
> +    };
> +    propagatedBuildInputs = [ NetServerCoro Plack ];
> +    buildInputs = [ TestSharedFork TestTCP ];
> +    meta = {
> +      description = "Coro based PSGI web server";
> +      license = with lib.licenses; [ artistic1 gpl1Plus ];
> +      mainProgram = "corona";
> +    };

Unrelated indentation change
