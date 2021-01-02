From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove maintainership of `ma27` from a few packages
Date: Sat, 02 Jan 2021 16:30:16 +0000
Message-ID: <108126.rc550897382@nixpkgs.nixlore.dev>
In-Reply-To: <108126.rc550793722@nixpkgs.nixlore.dev>
References: <108126@nixpkgs.nixlore.dev> <108126.rc550793722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108126#discussion_r550897382
X-GitHub-Login: ajs124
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

@siraben if it's still working and providing utility to someone, IMO we should keep it around "forever". If something hasn't broken in 16 years, which would it break now?
