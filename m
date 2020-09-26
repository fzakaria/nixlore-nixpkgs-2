From: "ento" <ento@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zerobin: update to v1.0.5
Date: Sat, 26 Sep 2020 22:34:32 +0000
Message-ID: <98734.rc495502064@nixpkgs.nixlore.dev>
In-Reply-To: <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
References: <98734@nixpkgs.nixlore.dev> <98734.patch.a9ce4c4a0ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98734#discussion_r495502064
X-GitHub-Login: ento
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zerobin/default.nix b/pkgs/development/python-modules/zerobin/default.nix
> @@ -1,24 +1,28 @@
> [...]
>  
>  buildPythonPackage {
>    pname = "zerobin";
> -  version = "20160108";
> +  version = "1.0.5";
>  
>    src = fetchFromGitHub {
>      owner = "sametmax";

I get redirected to this repo when I access sametmax/0bin: https://github.com/Tygs/0bin (same repo name, different owner name). I'd update the owner name here too to save a redirect when Nix builds
