From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aiojobs: init at 0.2.2
Date: Mon, 17 Aug 2020 06:29:27 +0000
Message-ID: <95419.rc471256513@nixpkgs.nixlore.dev>
In-Reply-To: <95419.rc470828278@nixpkgs.nixlore.dev>
References: <95419@nixpkgs.nixlore.dev> <95419.rc470828278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95419#discussion_r471256513
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiojobs/default.nix b/pkgs/development/python-modules/aiojobs/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, pygments
> +, lib
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "aiojobs";
> +  version = "0.2.2";
> +  format = "flit";

Can you make a code suggestion as to how to disable it.
