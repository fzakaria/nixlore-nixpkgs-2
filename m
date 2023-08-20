From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysim: init at unstable-2023-08-11
Date: Sun, 20 Aug 2023 22:12:27 +0000
Message-ID: <248897.rc1299442660@nixpkgs.nixlore.dev>
In-Reply-To: <248897.rc1299421601@nixpkgs.nixlore.dev>
References: <248897@nixpkgs.nixlore.dev> <248897.rc1299421601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248897#discussion_r1299442660
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smpp.pdu/default.nix b/pkgs/development/python-modules/smpp.pdu/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [
> +    setuptools
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +

Done.
