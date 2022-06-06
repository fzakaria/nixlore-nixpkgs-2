From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: add meta.mainProgram to many packages
Date: Mon, 06 Jun 2022 16:41:59 +0000
Message-ID: <172413.rc890335774@nixpkgs.nixlore.dev>
In-Reply-To: <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
References: <172413@nixpkgs.nixlore.dev> <172413.patch.1a5f94115ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172413#discussion_r890335774
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12995,12 +13117,13 @@ let
>        url = "mirror://cpan/authors/id/W/WY/WYANT/Mac-Pasteboard-0.011.tar.gz";
>        sha256 = "1a82pacp6pph3y2agdihzr4vc0phx85mq5am9czc81g8n484b35x";
>      };
> +    buildInputs = [ pkgs.darwin.apple_sdk.frameworks.ApplicationServices ];

Unrelated fix for darwin build?
