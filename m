From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: Use vampire and eprover from nixpkgs
Date: Sun, 02 Jan 2022 17:10:29 +0000
Message-ID: <153190.rc777234033@nixpkgs.nixlore.dev>
In-Reply-To: <153190.rc777221049@nixpkgs.nixlore.dev>
References: <153190@nixpkgs.nixlore.dev> <153190.rc777221049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153190#discussion_r777234033
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/eprover/default.nix b/pkgs/applications/science/logic/eprover/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
>    configureFlags = [
>      "--exec-prefix=$(out)"
>      "--man-prefix=$(out)/share/man"
> +    "--enable-ho"

We definitely want to package ehoh anyhow, but `eprover` should still be available.  This can also be in a different PR though.
