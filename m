From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmk: 0.0.45 -> 0.0.52
Date: Thu, 24 Jun 2021 10:56:16 +0000
Message-ID: <127863.rc657842685@nixpkgs.nixlore.dev>
In-Reply-To: <127863@nixpkgs.nixlore.dev>
References: <127863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127863#discussion_r657842685
X-GitHub-Login: SuperSandro2000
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

Missing maintainer.
