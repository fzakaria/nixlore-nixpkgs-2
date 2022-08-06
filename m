From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.quart: init at 0.17.0
Date: Sat, 06 Aug 2022 01:31:54 +0000
Message-ID: <168268.rc939464044@nixpkgs.nixlore.dev>
In-Reply-To: <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
References: <168268@nixpkgs.nixlore.dev> <168268.patch.cc54d4f45e78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168268#discussion_r939464044
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    pytest-asyncio
> +  ];
> +
> +  pythonImportsCheck = [ "quart" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pgjones.gitlab.io/quart/";
> +    description = "Python ASGI web microframework";

This is likely more searchable:

"ASGI web microframework, built as an asyncio alternative to Flask"
