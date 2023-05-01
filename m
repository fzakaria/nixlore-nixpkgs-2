From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 13:48:21 +0000
Message-ID: <229204.rc1181583195@nixpkgs.nixlore.dev>
In-Reply-To: <229204.rc1181430373@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev> <229204.rc1181430373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204#discussion_r1181583195
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/privacyidea/default.nix b/pkgs/applications/misc/privacyidea/default.nix
> @@ -52,7 +52,7 @@ let
>          doCheck = false;
>        });
>        # Required by flask-1.1
> -      jinja2 = super.jinja2.overridePythonAttrs (old: rec {

I don't remember path for this one, but jinja2 docs depended on it somewhere deep in dependency tree.
