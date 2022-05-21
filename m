From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zeronet-conservancy: init, zeronet: mark as vulnerable
Date: Sat, 21 May 2022 15:28:59 +0000
Message-ID: <173900.rc878708137@nixpkgs.nixlore.dev>
In-Reply-To: <173900.patch.373c5e82862c@nixpkgs.nixlore.dev>
References: <173900@nixpkgs.nixlore.dev> <173900.patch.373c5e82862c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173900#discussion_r878708137
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/zeronet/default.nix b/pkgs/applications/networking/p2p/zeronet/default.nix
> @@ -37,5 +37,9 @@ python3Packages.buildPythonApplication rec {
>      homepage = "https://zeronet.io/";
>      license = licenses.gpl2;
>      maintainers = with maintainers; [ fgaz ];
> +    knownVulnerabilities = [ ''
> +      Unmaintained. Probable XSS/code injection vulnerability.
> +      Switching to the maintained zeronet-conservancy package is recommended
> +    '' ];

If you don't use it yourself, why not drop this package. Interested parties can use the original package by overriding the fork.
