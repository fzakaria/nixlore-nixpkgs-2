From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quart: init at 0.16.2
Date: Sun, 06 Feb 2022 14:35:28 +0000
Message-ID: <157763.rc800188452@nixpkgs.nixlore.dev>
In-Reply-To: <157763.patch.6a1bb744c58f@nixpkgs.nixlore.dev>
References: <157763@nixpkgs.nixlore.dev> <157763.patch.6a1bb744c58f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157763#discussion_r800188452
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    pytest-asyncio
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "quart" ];
> +
> +  meta = with lib; {
> +    description = "Quart is a Python ASGI web microframework with the same API as Flask.";

Descriptions shouldn't have fullstops
