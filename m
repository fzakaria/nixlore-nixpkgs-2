From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python.nbxmpp:_0.6.10_=E2=86=92_1.0.2;_gajim:_1?= =?utf-8?q?.1.3_=E2=86=92_1.2.2?=
Date: Wed, 19 Aug 2020 07:51:57 +0000
Message-ID: <95785.rc472824378@nixpkgs.nixlore.dev>
In-Reply-To: <95785.patch.effe94294629@nixpkgs.nixlore.dev>
References: <95785@nixpkgs.nixlore.dev> <95785.patch.effe94294629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95785#discussion_r472824378
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
> @@ -19,32 +20,34 @@
>  
>  python3.pkgs.buildPythonApplication rec {
>    pname = "gajim";
> -  majorVersion = "1.1";
> -  version = "${majorVersion}.3";
> +  majorVersion = "1.2";
> +  version = "${majorVersion}.2";

alternatively
```suggestion
  version = "1.2.2";
```
