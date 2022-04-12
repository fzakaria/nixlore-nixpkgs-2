From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Tue, 12 Apr 2022 08:34:16 +0000
Message-ID: <168071.rc848142711@nixpkgs.nixlore.dev>
In-Reply-To: <168071.patch.d30d55000c6c@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev> <168071.patch.d30d55000c6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#discussion_r848142711
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apsw/default.nix b/pkgs/development/python-modules/apsw/default.nix
> @@ -37,23 +32,12 @@ buildPythonPackage rec {
>      sed -i '/print_version_info(write)/d' tests.py

this can safely be removed since
https://github.com/rogerbinns/apsw/commit/ccb06b6a5bc9f64000e5b9798aa7f2a625e3981e
