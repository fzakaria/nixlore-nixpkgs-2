From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.diagrams: init at 0.12.0
Date: Fri, 29 May 2020 09:01:37 +0000
Message-ID: <89127.rc432351952@nixpkgs.nixlore.dev>
In-Reply-To: <89127.rc432143718@nixpkgs.nixlore.dev>
References: <89127@nixpkgs.nixlore.dev> <89127.rc432143718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89127#discussion_r432351952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/graphviz/hardcode-graphviz-path.patch b/pkgs/development/python-modules/graphviz/hardcode-graphviz-path.patch
> @@ -67,26 +59,18 @@ index 7ec12f7..2e8550d 100644
> [...]
>                                     stdout=subprocess.PIPE,
>                                     stderr=subprocess.STDOUT,
>                                     startupinfo=mocker.ANY)
> -@@ -211,7 +214,7 @@ def test_version_mocked(mocker, Popen):
> +@@ -269,7 +270,7 @@ def test_version_mocked(mocker, Popen, stdout, expected):  # noqa: N803
>   
> -     assert version() == (1, 2, 3)
> +     assert version() == expected

This patch has only nix-specific changes.
