From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocron: init at 1.7
Date: Sun, 14 Nov 2021 20:05:20 +0000
Message-ID: <145003.rc748901700@nixpkgs.nixlore.dev>
In-Reply-To: <145003.rc747700417@nixpkgs.nixlore.dev>
References: <145003@nixpkgs.nixlore.dev> <145003.rc747700417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145003#discussion_r748901700
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocron/default.nix b/pkgs/development/python-modules/aiocron/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "aiocron" ];
> +
> +  meta = with lib; {
> +    description = "Crontabs for asyncio";
> +    homepage = "https://github.com/gawel/aiocron/";
> +    license = licenses.mit;

The nixpkgs manual states "By default meta.platforms is set to the same value as the interpreter unless overridden otherwise." though I didn't dig through the source to confirm that. Most python packages don't have a platform either.
