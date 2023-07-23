From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Jupyter extensions: make sure to run tests (as much as possible)
Date: Sun, 23 Jul 2023 21:46:58 +0000
Message-ID: <244492.rc1271562091@nixpkgs.nixlore.dev>
In-Reply-To: <244492.patch.635923cf53ff@nixpkgs.nixlore.dev>
References: <244492@nixpkgs.nixlore.dev> <244492.patch.635923cf53ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244492#discussion_r1271562091
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nbconvert/default.nix b/pkgs/development/python-modules/nbconvert/default.nix
> @@ -90,6 +91,10 @@ in buildPythonPackage rec {
>      pytestCheckHook
>    ];
>  
> +  checkInputs = [
> +    flaky

Please move into nativeCheckInputs
