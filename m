From: "jshholland" <jshholland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: 0.23 -> 1.0
Date: Mon, 12 Apr 2021 17:09:56 +0000
Message-ID: <119212.rc611808882@nixpkgs.nixlore.dev>
In-Reply-To: <119212.rc611631543@nixpkgs.nixlore.dev>
References: <119212@nixpkgs.nixlore.dev> <119212.rc611631543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119212#discussion_r611808882
X-GitHub-Login: jshholland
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

It should be gpl2Only, according the header [here](https://github.com/stacked-git/stgit/blob/master/stg#L8-L10)

Happy to add another commit for this, if you think it's worthwhile.
