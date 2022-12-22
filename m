From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Thu, 22 Dec 2022 20:10:24 +0000
Message-ID: <207115.rc1055813938@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1054884335@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1054884335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1055813938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico/default.nix b/pkgs/development/python-modules/yubico/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest ];
> +  propagatedBuildInputs = [ pyusb ];
> +
> +  checkPhase =  ''
> +    py.test -k "not usb"
> +  '';

https://github.com/NixOS/nixpkgs/blob/111ebb0f076cac006ce31dd87bfc3cdfa69b423d/pkgs/applications/misc/bikeshed/default.nix#L62
