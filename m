From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: make the test-driver a python package
Date: Thu, 09 Dec 2021 16:24:51 +0000
Message-ID: <149329.rc765951971@nixpkgs.nixlore.dev>
In-Reply-To: <149329.patch.ab693de868e1@nixpkgs.nixlore.dev>
References: <149329@nixpkgs.nixlore.dev> <149329.patch.ab693de868e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149329#discussion_r765951971
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/__init__.py b/nixos/lib/test-driver/test_driver/__init__.py
> @@ -0,0 +1,105 @@
> +#! /somewhere/python3

i think we can remove such lines. as this is a "real python package now" no one will ever run it like a script file with a shebang line again.
