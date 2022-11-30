From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kaldi-active-grammar: fix build
Date: Wed, 30 Nov 2022 17:04:30 +0000
Message-ID: <203485.rc1036231325@nixpkgs.nixlore.dev>
In-Reply-To: <203485.rc1035102241@nixpkgs.nixlore.dev>
References: <203485@nixpkgs.nixlore.dev> <203485.rc1035102241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203485#discussion_r1036231325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backports-zoneinfo/default.nix b/pkgs/development/python-modules/backports-zoneinfo/default.nix
> @@ -69,6 +69,9 @@ buildPythonPackage rec {
>      "test_folds_from_utc"
>      # backports.zoneinfo._common.ZoneInfoNotFoundError: 'No time zone found with key Eurasia/Badzone'
>      "test_bad_keys"
> +    # (on python38) AssertionError: datetime.timedelta(days=-1, seconds=84879) != datetime.timedelta(days=-1, seconds=84900) : 1880-07-31 00:00:00-00:25:21

We no longer support python 3.8
