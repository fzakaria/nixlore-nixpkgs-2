From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pystardict: init at 0.8
Date: Fri, 07 Jul 2023 15:47:49 +0000
Message-ID: <241711.rc1256036563@nixpkgs.nixlore.dev>
In-Reply-To: <241711.rc1255050718@nixpkgs.nixlore.dev>
References: <241711@nixpkgs.nixlore.dev> <241711.rc1255050718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241711#discussion_r1256036563
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pystardict/default.nix b/pkgs/development/python-modules/pystardict/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  pythonImportsCheck = [ "pystardict" ];
> +
> +  meta = with lib; {
> +    description =
> +      "Library for manipulating StarDict dictionaries from within Python";
> +    homepage = "https://github.com/lig/pystardict";
> +    license = licenses.gpl3Only;

Ahhh that's how you tell. Thanks for linking to direct part. Kept wondering what the difference was
