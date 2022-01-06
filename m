From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] qscintilla: fix build on darwin
Date: Thu, 06 Jan 2022 17:32:03 +0000
Message-ID: <150595.rc779723729@nixpkgs.nixlore.dev>
In-Reply-To: <150595.rc779715750@nixpkgs.nixlore.dev>
References: <150595@nixpkgs.nixlore.dev> <150595.rc779715750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150595#discussion_r779723729
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qscintilla-qt4/default.nix b/pkgs/development/python-modules/qscintilla-qt4/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, isPy3k
> +, isPyPy
> +, pkgs
> +, python
> +, pyqt4
> +}:
> +
> +disabledIf (isPy3k || isPyPy)

It was just a 100% copy of what was in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/qscintilla/default.nix -- I didn't do any of the refactoring you're looking into now!
