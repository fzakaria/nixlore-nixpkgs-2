From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: 0.23 -> 1.0
Date: Mon, 12 Apr 2021 13:32:19 +0000
Message-ID: <119212.rc611631543@nixpkgs.nixlore.dev>
In-Reply-To: <119212.patch.248a6da7f6f5@nixpkgs.nixlore.dev>
References: <119212@nixpkgs.nixlore.dev> <119212.patch.248a6da7f6f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119212#discussion_r611631543
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/stgit/default.nix b/pkgs/applications/version-management/git-and-tools/stgit/default.nix
> @@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
>  
>    meta = with lib; {
>      description = "A patch manager implemented on top of Git";
> -    homepage = "http://procode.org/stgit/";
> +    homepage = "https://stacked-git.github.io/";
>      license = licenses.gpl2;

gpl2Only or gpl2Plus?
