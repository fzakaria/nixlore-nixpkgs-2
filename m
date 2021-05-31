From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Mon, 31 May 2021 10:01:02 +0000
Message-ID: <121606.rc642372292@nixpkgs.nixlore.dev>
In-Reply-To: <121606.patch.bb6aec6f4919@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.patch.bb6aec6f4919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r642372292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit/default.nix b/pkgs/development/python-modules/qiskit/default.nix
> @@ -8,22 +8,36 @@
> [...]
>  , qiskit-ignis
>  , qiskit-terra
> +  # Optional inputs
> +, withOptionalPackages ? false
> +, qiskit-finance ? null
> +, qiskit-machine-learning ? null
> +, qiskit-nature ? null
> +, qiskit-optimization ? null

```suggestion
, withOptionalPackages ? false
, qiskit-finance
, qiskit-machine-learning
, qiskit-nature
, qiskit-optimization
```
