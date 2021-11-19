From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Jellyfish: init at 2.3.0
Date: Fri, 19 Nov 2021 22:31:47 +0000
Message-ID: <143066.rc753571126@nixpkgs.nixlore.dev>
In-Reply-To: <143066.rc753518791@nixpkgs.nixlore.dev>
References: <143066@nixpkgs.nixlore.dev> <143066.rc753518791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143066#discussion_r753571126
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/jellyfish/default.nix b/pkgs/applications/science/biology/jellyfish/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, lib }:
> +
> +stdenv.mkDerivation rec {
> +    pname = "jellyfish";
> +    version = "2.3.0";
> +
> +    src = fetchurl {
> +        url = "https://github.com/gmarcais/Jellyfish/releases/download/v${version}/${pname}-${version}.tar.gz";

I just insert a wrong SHA256 hash (all 0's) and copy the correct hash from the error message, it's called TOFU (trust on first use)
