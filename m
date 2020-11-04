From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlykey-cli: init 1.2.2
Date: Wed, 04 Nov 2020 00:42:21 +0000
Message-ID: <102674.rc517036060@nixpkgs.nixlore.dev>
In-Reply-To: <102674.patch.997098b8b5a7@nixpkgs.nixlore.dev>
References: <102674@nixpkgs.nixlore.dev> <102674.patch.997098b8b5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102674#discussion_r517036060
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/onlykey-cli/default.nix b/pkgs/tools/security/onlykey-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs =
> +    with python3Packages; [ hidapi aenum six prompt_toolkit pynacl ecdsa cython ];
> +
> +  meta = with lib; {
> +    description = "OnlyKey client and command-line tool";
> +    homepage = "https://github.com/trustcrypto/python-onlykey";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ranfdev ];

Does this work on all platforms?
