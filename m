From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Bump a few packages related to the Matrix ecosystem
Date: Mon, 17 Aug 2020 19:26:53 +0000
Message-ID: <95708.rc471727164@nixpkgs.nixlore.dev>
In-Reply-To: <95708.rc471722915@nixpkgs.nixlore.dev>
References: <95708@nixpkgs.nixlore.dev> <95708.rc471722915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95708#discussion_r471727164
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/canonicaljson/default.nix b/pkgs/development/python-modules/canonicaljson/default.nix
> @@ -4,11 +4,11 @@
>  
>  buildPythonPackage rec {
>    pname = "canonicaljson";
> -  version = "1.1.4";
> +  version = "1.3.0";

otherwise LGTM
```
https://github.com/NixOS/nixpkgs/pull/95708
2 packages failed to build:
python27Packages.canonicaljson python27Packages.signedjson

7 packages built:
element-desktop matrix-synapse matrixcli python37Packages.canonicaljson python37Packages.signedjson python38Packages.canonicaljson python38Packages.signedjson
```
