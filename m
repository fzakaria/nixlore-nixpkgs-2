From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove maintainership of `ma27` from a few packages
Date: Fri, 01 Jan 2021 18:33:54 +0000
Message-ID: <108126.rc550793722@nixpkgs.nixlore.dev>
In-Reply-To: <108126.patch.0d3f7b6f4a17@nixpkgs.nixlore.dev>
References: <108126@nixpkgs.nixlore.dev> <108126.patch.0d3f7b6f4a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108126#discussion_r550793722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/htmltreediff/default.nix b/pkgs/development/python-modules/htmltreediff/default.nix
> @@ -21,6 +21,6 @@ buildPythonPackage rec {
>      description = " Structure-aware diff for html and xml documents";
>      homepage = "https://github.com/christian-oudard/htmltreediff";
>      license = licenses.bsdOriginal;
> -    maintainers = with maintainers; [ ma27 ];
> +    maintainers = with maintainers; [ ];

This project did not receive any commits for 10 years. I think this can be potentially removed.
