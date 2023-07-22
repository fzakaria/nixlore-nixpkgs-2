From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.python-youtube: 0.9.0 -> 0.9.1
Date: Sat, 22 Jul 2023 04:31:55 +0000
Message-ID: <244573.rc1271242532@nixpkgs.nixlore.dev>
In-Reply-To: <244573.rc1271241039@nixpkgs.nixlore.dev>
References: <244573@nixpkgs.nixlore.dev> <244573.rc1271241039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244573#discussion_r1271242532
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-youtube/default.nix b/pkgs/development/python-modules/python-youtube/default.nix
> @@ -47,24 +45,6 @@ buildPythonPackage rec {
> [...]
> -      python3.10-python-youtube> E       AssertionError: 8087 != '8087'
> -      python3.10-python-youtube> tests/models/test_videos.py:76: AssertionError
> -    */
> -    "testVideoStatistics"
> -  ];
> -
>    meta = with lib; {
>      description = "A simple Python wrapper around for YouTube Data API";

https://github.com/sns-sdks/python-youtube/issues/161
