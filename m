From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:44:03 +0000
Message-ID: <213222.rc1090149820@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.3f9b19070c93@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.3f9b19070c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090149820
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dataproperty/default.nix b/pkgs/development/python-modules/dataproperty/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "dataproperty";
> +  version = "0.55.0";
> +
> +  propagatedBuildInputs = [ mbstrdecoder typepy ];
> +  doCheck = false;

Why disabling test ?
