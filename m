From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Sun, 03 Dec 2023 11:05:16 +0000
Message-ID: <228099.rc1413049151@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.5796bf10747f@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.5796bf10747f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1413049151
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ots-python/default.nix b/pkgs/development/python-modules/ots-python/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  doCheck = true;
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python wrapper for ots (OpenType Sanitizer)";
> +    homepage = "https://github.com/googlefonts/ots-python";

The homepage naturally will stay the same.
