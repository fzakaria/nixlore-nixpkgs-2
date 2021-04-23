From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.regex: 2020.11.13 -> 2021.4.4
Date: Fri, 23 Apr 2021 14:50:26 +0000
Message-ID: <118522.rc619281999@nixpkgs.nixlore.dev>
In-Reply-To: <118522.rc611732482@nixpkgs.nixlore.dev>
References: <118522@nixpkgs.nixlore.dev> <118522.rc611732482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118522#discussion_r619281999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -22,10 +21,12 @@ buildPythonPackage rec {
>    # No tests in archive
>    doCheck = false;

Tests are enabled now. Would be happy to hear about a more elegant solution :wink:
