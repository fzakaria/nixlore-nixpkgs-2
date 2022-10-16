From: "kittywitch" <kittywitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 20:44:09 +0000
Message-ID: <196312.rc996492611@nixpkgs.nixlore.dev>
In-Reply-To: <196312.rc996488877@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev> <196312.rc996488877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#discussion_r996492611
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    requests-oauthlib
> +    typing-extensions
> +    pydantic
> +  ];
> +
> +  checkInputs = [
> +    unittestCheckHook
> +    pytest

Can you either do this as your own commit or point me towards where to find how to drop coverage arguments?
