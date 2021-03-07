From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sun, 07 Mar 2021 02:47:38 +0000
Message-ID: <115114.rc588962405@nixpkgs.nixlore.dev>
In-Reply-To: <115114.patch.00f033ad8381@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev> <115114.patch.00f033ad8381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#discussion_r588962405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-inspect/default.nix b/pkgs/development/python-modules/typing-inspect/default.nix
> @@ -16,16 +18,26 @@ buildPythonPackage rec {
>      sha256 = "1dzs9a1pr23dhbvmnvms2jv7l7jk26023g5ysf0zvnq8b791s6wg";
>    };
>  
> +  patches = lib.optional (pythonAtLeast "3.9") [

Can we apply this unconditionally?
