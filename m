From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Sat, 21 Nov 2020 00:03:12 +0000
Message-ID: <104405.rc528032061@nixpkgs.nixlore.dev>
In-Reply-To: <104405.rc528028797@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev> <104405.rc528028797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#discussion_r528032061
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco_collections/default.nix b/pkgs/development/python-modules/jaraco_collections/default.nix
> @@ -10,6 +10,8 @@ buildPythonPackage rec {
>      sha256 = "be570ef4f2e7290b757449395238fa63d70a9255574624e73c5ff9f1ee554721";
>    };
>  
> +  pythonNamespaces = [ "jaraco" ];

and I was worried about python potentially introducing many .pyc's
