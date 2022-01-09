From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptoolsCheckHook: deprecate
Date: Sun, 09 Jan 2022 08:29:27 +0000
Message-ID: <124002.rc780749853@nixpkgs.nixlore.dev>
In-Reply-To: <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
References: <124002@nixpkgs.nixlore.dev> <124002.patch.64e2365949fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124002#discussion_r780749853
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-subtests/default.nix b/pkgs/development/python-modules/pytest-subtests/default.nix
> @@ -18,6 +19,8 @@ buildPythonPackage rec {
>  
>    nativeBuildInputs = [ setuptools-scm ];
>  
> +  propagatedBuildInputs = [ pytest ];

pytest extensions should not propagate pytest so it is possible to use them with different versions of pytest
