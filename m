From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: use qt515
Date: Mon, 14 Sep 2020 11:58:51 +0000
Message-ID: <97586.rc487855874@nixpkgs.nixlore.dev>
In-Reply-To: <97586.rc487842915@nixpkgs.nixlore.dev>
References: <97586@nixpkgs.nixlore.dev> <97586.rc487842915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97586#discussion_r487855874
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9,16 +9,13 @@
>  { pkgs
>  , stdenv
>  , python
> +, qt5
> +, libsForQt5

That was not intended. Is it feasible to fix all python packages that were broken by this or should we change the python packages back to use Qt 5.14, while using pyqtwebengine with Qt 5.15 only for qutebrowser?
