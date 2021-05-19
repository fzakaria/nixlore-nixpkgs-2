From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.karton-yaramatcher: 1.1.0 -> 1.1.1
Date: Wed, 19 May 2021 15:41:16 +0000
Message-ID: <123668.rc635364936@nixpkgs.nixlore.dev>
In-Reply-To: <123668.patch.94cd3ca38bc9@nixpkgs.nixlore.dev>
References: <123668@nixpkgs.nixlore.dev> <123668.patch.94cd3ca38bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123668#discussion_r635364936
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/karton-yaramatcher/default.nix b/pkgs/development/python-modules/karton-yaramatcher/default.nix
> @@ -24,7 +24,6 @@ buildPythonPackage rec {
>  
>    postPatch = ''
>      substituteInPlace requirements.txt \
> -      --replace "karton-core==4.0.5" "karton-core" \
>        --replace "yara-python==4.0.2" "yara-python" \

This looks that the change for `yara-python` is [out-dated](https://github.com/CERT-Polska/karton-yaramatcher/blob/master/requirements.txt#L2) and can be removed, too.
