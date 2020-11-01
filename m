From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Sun, 01 Nov 2020 16:43:59 +0000
Message-ID: <102306.rc515644046@nixpkgs.nixlore.dev>
In-Reply-To: <102306.rc515636067@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev> <102306.rc515636067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#discussion_r515644046
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-Photos/default.nix b/pkgs/development/python-modules/pyobjc-framework-Photos/default.nix
> @@ -11,7 +11,7 @@ buildPythonPackage rec {
>      inherit pname version;
>      sha256 = "0xgj5h22cijihir97dbwbblkxn55hx5xdicmiwfn8a1lky7mklvd";
>    };
> -

No longer required. I had some whitespace before the ``<% if...`` in the template file and they where written to the final file.
