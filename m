From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biliass: 1.3.5 -> 1.3.4
Date: Tue, 02 Aug 2022 03:47:24 +0000
Message-ID: <184012.rc935087774@nixpkgs.nixlore.dev>
In-Reply-To: <184012.rc933999486@nixpkgs.nixlore.dev>
References: <184012@nixpkgs.nixlore.dev> <184012.rc933999486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184012#discussion_r935087774
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -2,20 +2,20 @@
>  , buildPythonPackage
>  , fetchPypi
>  , pythonOlder
> -, protobuf
> +, protobuf4_21

Do you mean that I should add it to all-packages.nix or add it as a local override as I do?
