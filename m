From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Paperwork 2.0
Date: Sun, 01 Nov 2020 09:32:31 +0000
Message-ID: <102235.rc515598448@nixpkgs.nixlore.dev>
In-Reply-To: <102235.patch.f269e315ec65@nixpkgs.nixlore.dev>
References: <102235@nixpkgs.nixlore.dev> <102235.patch.f269e315ec65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102235#discussion_r515598448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fabulous/default.nix b/pkgs/development/python-modules/fabulous/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    pillow
> +  ];
> +
> +  checkPhase = ''
> +    for i in tests/*.py; do
> +      python $i

`${python.interpreter}`; there are more than CPython.
