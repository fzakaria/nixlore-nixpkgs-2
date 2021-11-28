From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: 0.20.1 -> 0.20.3
Date: Sun, 28 Nov 2021 14:35:21 +0000
Message-ID: <147368.rc757905736@nixpkgs.nixlore.dev>
In-Reply-To: <147368.rc756971594@nixpkgs.nixlore.dev>
References: <147368@nixpkgs.nixlore.dev> <147368.rc756971594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147368#discussion_r757905736
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httplib2/default.nix b/pkgs/development/python-modules/httplib2/default.nix
> @@ -45,12 +39,25 @@ buildPythonPackage rec {
>      pytestCheckHook

`cryptography` is indeed missing. It's part of `requirements-test.txt` but I missed it. Thanks

`meta` updated to point to https://github.com/httplib2/httplib2
