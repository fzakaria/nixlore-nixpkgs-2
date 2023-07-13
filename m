From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_docutils:_0.19_=E2=86=92_0.20.1?=
Date: Thu, 13 Jul 2023 00:33:12 +0000
Message-ID: <243078.rc1261848045@nixpkgs.nixlore.dev>
In-Reply-To: <243078.patch.56f5962f8804@nixpkgs.nixlore.dev>
References: <243078@nixpkgs.nixlore.dev> <243078.patch.56f5962f8804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243078#discussion_r1261848045
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docutils/default.nix b/pkgs/development/python-modules/docutils/default.nix
> @@ -8,15 +8,15 @@
> [...]
>    disabled = pythonOlder "3.7";
>  
>    format = "setuptools";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-M5laZ1PDC39Xf+v8LFBBH+xqrH9//rfEz+WZEHLc+eY=";
> +    sha256 = "8IpOJ2w6FYOobc4+NKuj/gTQK7ot1R7RYQYkToqSPjs=";

```suggestion
    hash = "sha256-8IpOJ2w6FYOobc4+NKuj/gTQK7ot1R7RYQYkToqSPjs=";
```
