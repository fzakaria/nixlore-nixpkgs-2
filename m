From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.tensorflow: cleanups
Date: Tue, 16 Nov 2021 23:57:03 +0000
Message-ID: <146285.rc750778784@nixpkgs.nixlore.dev>
In-Reply-To: <146285.rc750733885@nixpkgs.nixlore.dev>
References: <146285@nixpkgs.nixlore.dev> <146285.rc750733885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146285#discussion_r750778784
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
> @@ -102,10 +94,10 @@ in buildPythonPackage {
>      (
>        cd unpacked/tensorflow*
>        # relax too strict versions in setup.py
> -      patch -p 1 < ${patch}
> +      patch -p 1 < ${./relax-dependencies.patch}

Okay, I revert that. Thanks!
