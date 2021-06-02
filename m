From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mbuffer: Clarify gpl3 license
Date: Wed, 02 Jun 2021 16:01:51 +0000
Message-ID: <124664.rc644107293@nixpkgs.nixlore.dev>
In-Reply-To: <124664.rc640956174@nixpkgs.nixlore.dev>
References: <124664@nixpkgs.nixlore.dev> <124664.rc640956174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124664#discussion_r644107293
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mbuffer/default.nix b/pkgs/tools/misc/mbuffer/default.nix
> @@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      homepage = "http://www.maier-komor.de/mbuffer.html";
>      description  = "A tool for buffering data streams with a large set of unique features";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Only;

The response from Thomas is that he wants to check newer versions before accepting them, so gpl3Only is the correct choice here.
