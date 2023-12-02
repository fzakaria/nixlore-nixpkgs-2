From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sat, 02 Dec 2023 22:08:08 +0000
Message-ID: <228099.rc1412885479@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.f810b9c9d0d8@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.f810b9c9d0d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1412885479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kurbopy/default.nix b/pkgs/development/python-modules/kurbopy/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    unzip
> +  ];
> +  preCheck = ''
> +    unzip -o $dist/*.whl

Hmm interesting. Could you explain this a bit in a comment?
