From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Wed, 15 Dec 2021 17:15:59 +0000
Message-ID: <150595.rc769830446@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc769728704@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc769728704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r769830446
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt4/default.nix b/pkgs/development/python-modules/qscintilla-qt4/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pkgs
> +, python
> +, pyqt4
> +}:
> +
> +disabledIf (isPy3k || isPyPy)
> +  (buildPythonPackage {
> +    # TODO: Qt5 support

Qt5 support dropped in the latest additional commits!
