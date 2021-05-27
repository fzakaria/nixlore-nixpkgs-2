From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Thu, 27 May 2021 12:32:44 +0000
Message-ID: <121606.rc640578008@nixpkgs.nixlore.dev>
In-Reply-To: <121606.rc637536800@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.rc637536800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r640578008
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -61,16 +76,10 @@ buildPythonPackage rec {
>      pybind11

Moving it to ``nativeBuildInputs`` causes build failure in downstream ``qiskit`` b/c it expects pybind11 to be installed for qiskit-aer. https://github.com/NixOS/nixpkgs/pull/121606#issuecomment-849592645
