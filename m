From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase64: switch to pytestCheckHook
Date: Mon, 23 Aug 2021 08:41:36 +0000
Message-ID: <135347.rc693776485@nixpkgs.nixlore.dev>
In-Reply-To: <135347.patch.9bec0bea0ab8@nixpkgs.nixlore.dev>
References: <135347@nixpkgs.nixlore.dev> <135347.patch.9bec0bea0ab8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135347#discussion_r693776485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybase64/default.nix b/pkgs/development/python-modules/pybase64/default.nix
> @@ -1,26 +1,28 @@
> [...]
> +  disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "f0e0db1dee2a2cbf35e6710ea138594ecc1e0f491ff9103f136de83d8f159315";
>    };
>  
> -  propagatedBuildInputs = [ six ];

I couldn't find six in the upstream code. This should be fine.
