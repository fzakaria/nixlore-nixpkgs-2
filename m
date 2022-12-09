From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] or-tools: enable cross-compilation
Date: Fri, 09 Dec 2022 18:31:34 +0000
Message-ID: <205199.rc1044727215@nixpkgs.nixlore.dev>
In-Reply-To: <205199.rc1044249950@nixpkgs.nixlore.dev>
References: <205199@nixpkgs.nixlore.dev> <205199.rc1044249950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205199#discussion_r1044727215
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybind11/default.nix b/pkgs/development/python-modules/pybind11/default.nix
> @@ -30,6 +39,7 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = lib.optionals (pythonOlder "3.9") [ libxcrypt ];
> +  propagatedBuildInputs = [ setupHook ];

I renamed the function in the setup hook and added a comment.
