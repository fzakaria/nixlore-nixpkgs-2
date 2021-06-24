From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.milc: 1.3.0 -> 1.4.2; python3Packages.hid: init at 1.0.4
Date: Thu, 24 Jun 2021 07:36:59 +0000
Message-ID: <127976.rc657700604@nixpkgs.nixlore.dev>
In-Reply-To: <127976.patch.a4fccd0a64f6@nixpkgs.nixlore.dev>
References: <127976@nixpkgs.nixlore.dev> <127976.patch.a4fccd0a64f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127976#discussion_r657700604
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hid/default.nix b/pkgs/development/python-modules/hid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sed -i -e "s|libhidapi|$hidapi/libhidapi|" hid/__init__.py
> +  '';
> +
> +  meta = with lib; {
> +    description = "hidapi bindings in ctypes";
> +    homepage = "https://github.com/apmorton/pyhidapi";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ ];

Can be set a maintainer?
