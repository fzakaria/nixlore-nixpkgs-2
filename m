From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.qiskit: 0.25.0 -> 0.26.2
Date: Sun, 23 May 2021 12:12:35 +0000
Message-ID: <121606.rc637536800@nixpkgs.nixlore.dev>
In-Reply-To: <121606.patch.2d90781e4d78@nixpkgs.nixlore.dev>
References: <121606@nixpkgs.nixlore.dev> <121606.patch.2d90781e4d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121606#discussion_r637536800
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-aer/default.nix b/pkgs/development/python-modules/qiskit-aer/default.nix
> @@ -61,16 +76,10 @@ buildPythonPackage rec {
>      pybind11

Shouldn't this be in `nativeBuildInputs`?
