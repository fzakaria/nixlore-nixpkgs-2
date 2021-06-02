From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Wed, 02 Jun 2021 00:11:47 +0000
Message-ID: <121606.rc643564728@nixpkgs.nixlore.dev>
In-Reply-To: <121606.rc642372492@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.rc642372492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r643564728
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -32,7 +46,7 @@ buildPythonPackage rec {
>      qiskit-ibmq-provider
>      qiskit-ignis
>      qiskit-terra
> -  ];
> +  ] ++ lib.optionals withOptionalPackages optionalQiskitPackages;

Removed optional inputs entirely.
