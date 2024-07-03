From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.xontrib-*: init at various
Date: Wed, 03 Jul 2024 23:45:09 +0000
Message-ID: <241386.rc1664913811@nixpkgs.nixlore.dev>
In-Reply-To: <241386.patch.8877785acb45@nixpkgs.nixlore.dev>
References: <241386@nixpkgs.nixlore.dev> <241386.patch.8877785acb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241386#discussion_r1664913811
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix b/pkgs/by-name/xo/xonsh/xontribs/xonsh-direnv/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  direnv,
> +  setuptools,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "xonsh-direnv";
> +  version = "1.7.0";

Instead of this bulk inclusion, why not including one by one?
This should not be so hard, and also will be helpful in future bisections.
