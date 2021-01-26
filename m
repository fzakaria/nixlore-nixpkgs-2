From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocoap: init at 0.4b3
Date: Tue, 26 Jan 2021 14:00:33 +0000
Message-ID: <109482.rc564530785@nixpkgs.nixlore.dev>
In-Reply-To: <109482.rc562444329@nixpkgs.nixlore.dev>
References: <109482@nixpkgs.nixlore.dev> <109482.rc562444329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109482#discussion_r564530785
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocoap/default.nix b/pkgs/development/python-modules/aiocoap/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    cbor2
> +    hkdf
> +    linkheader
> +    uvloop
> +    websockets

Thanks for the feedback. I will check that.
