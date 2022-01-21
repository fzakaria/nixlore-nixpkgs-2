From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gprojector: init at 3.0.2
Date: Fri, 21 Jan 2022 15:04:23 +0000
Message-ID: <154932.rc789733505@nixpkgs.nixlore.dev>
In-Reply-To: <154932.rc789517705@nixpkgs.nixlore.dev>
References: <154932@nixpkgs.nixlore.dev> <154932.rc789517705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154932#discussion_r789733505
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/gprojector/default.nix b/pkgs/applications/science/astronomy/gprojector/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, jre
> +, makeDesktopItem
> +, copyDesktopItems
> +, makeWrapper
> +, extraJavaArgs ? "-Xms512M -Xmx2000M"
> +}:
> +
> +stdenv.mkDerivation rec {

Yep, you're absolutely right, thanks for the suggestion!
