From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: Use vampire and eprover from nixpkgs
Date: Sun, 02 Jan 2022 19:25:40 +0000
Message-ID: <153190.rc777245568@nixpkgs.nixlore.dev>
In-Reply-To: <153190.rc777221049@nixpkgs.nixlore.dev>
References: <153190@nixpkgs.nixlore.dev> <153190.rc777221049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153190#discussion_r777245568
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/eprover/default.nix b/pkgs/applications/science/logic/eprover/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--exec-prefix=$(out)"
>      "--man-prefix=$(out)/share/man"
> +    "--enable-ho"

I've added an option to the derivation now
