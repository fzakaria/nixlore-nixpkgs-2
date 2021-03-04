From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] natron: 2.1.9 -> 2.3.15
Date: Thu, 04 Mar 2021 13:51:28 +0000
Message-ID: <113314.rc587484982@nixpkgs.nixlore.dev>
In-Reply-To: <113314.rc579904289@nixpkgs.nixlore.dev>
References: <113314@nixpkgs.nixlore.dev> <113314.rc579904289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113314#discussion_r587484982
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside/shiboken.nix b/pkgs/development/python-modules/pyside/shiboken.nix
> @@ -18,7 +18,6 @@ buildPythonPackage rec {
>    pname = "pyside-shiboken";
>    version = "1.2.4";
>    format = "other";
> -  disabled = !isPy3k;

I don't know whether it works in Python3. I just found out it is required as a dependency of Natron that requires Python2 and it works out of the box.

Extracted into #115081.
