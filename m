From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.json-schema-for-humans: 0.27.1 -> 0.31.0
Date: Sun, 07 Mar 2021 08:12:43 +0000
Message-ID: <115114.rc588991597@nixpkgs.nixlore.dev>
In-Reply-To: <115114.rc588962405@nixpkgs.nixlore.dev>
References: <115114@nixpkgs.nixlore.dev> <115114.rc588962405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115114#discussion_r588991597
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-inspect/default.nix b/pkgs/development/python-modules/typing-inspect/default.nix
> @@ -16,16 +18,26 @@ buildPythonPackage rec {
>      sha256 = "1dzs9a1pr23dhbvmnvms2jv7l7jk26023g5ysf0zvnq8b791s6wg";
>    };
>  
> +  patches = lib.optional (pythonAtLeast "3.9") [

I don't think so. I saw failures if the patch is applied to Python 3.7/3.8. Let me test again.
