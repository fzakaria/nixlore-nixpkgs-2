From: "mbalatsko" <mbalatsko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.checksumdir: init at 1.2.0
Date: Mon, 18 Sep 2023 06:23:09 +0000
Message-ID: <255497.rc1328285271@nixpkgs.nixlore.dev>
In-Reply-To: <255497.rc1328211538@nixpkgs.nixlore.dev>
References: <255497@nixpkgs.nixlore.dev> <255497.rc1328211538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255497#discussion_r1328285271
X-GitHub-Login: mbalatsko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/checksumdir/default.nix b/pkgs/development/python-modules/checksumdir/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = version;
> +    hash = "sha256-PO8sRGFQ1Dt/UYJuFH6Y3EaQVaS+4DJlOQtvF8ZmBWQ=";
> +  };
> +
> +  nativeBuildInputs = [
> +    poetry-core
> +    setuptools
> +    wheel

Tried it out, we do need `setuptools`, but we do not need `wheel`, good catch! Fixed
