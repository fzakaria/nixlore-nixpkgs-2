From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add meta.mainProgram to many packages
Date: Thu, 14 Apr 2022 17:15:56 +0000
Message-ID: <166865.rc850647887@nixpkgs.nixlore.dev>
In-Reply-To: <166865.patch.0e802eafad4b@nixpkgs.nixlore.dev>
References: <166865@nixpkgs.nixlore.dev> <166865.patch.0e802eafad4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166865#discussion_r850647887
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bayescan/default.nix b/pkgs/applications/science/biology/bayescan/default.nix
> @@ -34,6 +34,7 @@ stdenv.mkDerivation rec {
>      homepage = "http://cmpg.unibe.ch/software/BayeScan";
>      license = licenses.gpl3;
>      maintainers = [ maintainers.bzizou ];
> +    mainProgram = "bayescan_2.1";

This may break when the package is updated to a new version
