From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: 4.2.3 -> 4.2.7
Date: Mon, 07 Jun 2021 03:39:36 +0000
Message-ID: <125970.rc646251398@nixpkgs.nixlore.dev>
In-Reply-To: <125970.rc646210837@nixpkgs.nixlore.dev>
References: <125970@nixpkgs.nixlore.dev> <125970.rc646210837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125970#discussion_r646251398
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/programming/fdr/default.nix b/pkgs/applications/science/programming/fdr/default.nix
> @@ -1,9 +1,10 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "fdr-4.2.3";
> -  src = fetchurl {
> -    url = "https://www.cs.ox.ac.uk/projects/fdr/downloads/fdr-3789-linux-x86_64.tar.gz";
> -    sha256 = "0n2yqichym5xdawlgk3r7yha88k7ycnx6585jfrcm7043sls1i88";
> +  pname = "fdr";
> +  version = "4.2.7";
> +  src = builtins.fetchTarball {

Ah, when I saw the forbidden in the evaluation I thought that might be the case. Have reverted that now.
