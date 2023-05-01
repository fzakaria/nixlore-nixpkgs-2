From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.jinja2: fix build of both python and documentation
Date: Mon, 01 May 2023 07:06:47 +0000
Message-ID: <229204.rc1181430373@nixpkgs.nixlore.dev>
In-Reply-To: <229204.patch.4a668372c1b3@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev> <229204.patch.4a668372c1b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204#discussion_r1181430373
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/privacyidea/default.nix b/pkgs/applications/misc/privacyidea/default.nix
> @@ -52,7 +52,7 @@ let
>          doCheck = false;
>        });
>        # Required by flask-1.1
> -      jinja2 = super.jinja2.overridePythonAttrs (old: rec {

why is this still needed?
