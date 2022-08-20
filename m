From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] zonemaster-cli: init at 4.0.1
Date: Sat, 20 Aug 2022 20:20:24 +0000
Message-ID: <187052.rc950737394@nixpkgs.nixlore.dev>
In-Reply-To: <187052.rc950015310@nixpkgs.nixlore.dev>
References: <187052@nixpkgs.nixlore.dev> <187052.rc950015310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187052#discussion_r950737394
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -26049,6 +26091,90 @@ let
> [...]
> +    };
> +    propagatedBuildInputs = [
> +      JSONXS
> +      MooseXGetopt
> +      TextReflow
> +      ZonemasterEngine
> +      ZonemasterLDNS
> +      libintlperl

Fixed.
