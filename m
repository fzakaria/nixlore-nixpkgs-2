From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.openshift: init at 0.12.0
Date: Tue, 20 Apr 2021 15:31:03 +0000
Message-ID: <119960.rc616797102@nixpkgs.nixlore.dev>
In-Reply-To: <119960.patch.b02d4a38d961@nixpkgs.nixlore.dev>
References: <119960@nixpkgs.nixlore.dev> <119960.patch.b02d4a38d961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119960#discussion_r616797102
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openshift/default.nix b/pkgs/development/python-modules/openshift/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  lib
> +  , buildPythonPackage
> +  , fetchPypi
> +  , jinja2
> +  , kubernetes
> +  , ruamel-yaml
> +  , six
> +  , python-string-utils

This formatting is a bit non-standard. I wouldn't usually call this out, but this doesn't fit any of the patterns I've seen used commonly.
