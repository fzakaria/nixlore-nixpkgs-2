From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flare-floss: 1.7.0 -> 2.0.0
Date: Mon, 25 Jul 2022 12:57:44 +0000
Message-ID: <182814.rc928853952@nixpkgs.nixlore.dev>
In-Reply-To: <182814.patch.647d05a32138@nixpkgs.nixlore.dev>
References: <182814@nixpkgs.nixlore.dev> <182814.patch.647d05a32138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182814#discussion_r928853952
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-flirt/default.nix b/pkgs/development/python-modules/python-flirt/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [ "flirt" ];
> +
> +  meta = with lib; {
> +    description = "Python library for parsing, compiling, and matching Fast Library Identification and Recognition Technology (FLIRT) signatures";
> +    homepage = "https://github.com/williballenthin/lancelot/tree/master/pyflirt";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ sbruder ];

It would be nice if someone would maintain, or at least co-maintain, the package.
