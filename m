From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 08 Jan 2023 08:47:59 +0000
Message-ID: <207115.rc1064104298@nixpkgs.nixlore.dev>
In-Reply-To: <207115.rc1062567479@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.rc1062567479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1064104298
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yubico/default.nix b/pkgs/development/python-modules/yubico/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ pyusb ];
> +
> +  checkInputs = [ pytestCheckHook ];
> +  pythonImportsCheck = [ "yubico" ];
> +
> +  checkPhase =  ''
> +    py.test -k "not usb"
> +  '';

Done.
