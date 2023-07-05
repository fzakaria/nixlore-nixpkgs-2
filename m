From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nitrokey-app2: init at 2.0.1
Date: Wed, 05 Jul 2023 00:47:25 +0000
Message-ID: <239052.rc1252432919@nixpkgs.nixlore.dev>
In-Reply-To: <239052.rc1249580753@nixpkgs.nixlore.dev>
References: <239052@nixpkgs.nixlore.dev> <239052.rc1249580753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239052#discussion_r1252432919
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix b/pkgs/tools/security/nitrokey-app2/pyqt5-stubs.nix
> @@ -0,0 +1,57 @@
> [...]
> +    pyqtchart
> +    pyqt3d
> +    pyqtdatavisualization
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mypy

I had to `postPatch`-away an entire test file to remove the dependency to mypy, but it works now without it.
