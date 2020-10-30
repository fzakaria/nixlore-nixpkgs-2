From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyqtgraph: use PyQt5 and enable tests
Date: Fri, 30 Oct 2020 17:06:03 +0000
Message-ID: <102100.rc515246458@nixpkgs.nixlore.dev>
In-Reply-To: <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
References: <102100@nixpkgs.nixlore.dev> <102100.patch.dd56df4211e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102100#discussion_r515246458
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqtgraph/default.nix b/pkgs/development/python-modules/pyqtgraph/default.nix
> @@ -1,24 +1,49 @@
>  { stdenv
> +, pkgs

avoid passing in `pkgs`
